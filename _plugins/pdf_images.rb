# PDF figures: write  ![A plot](plot.pdf)  and the page shows it as a picture.
#
# Browsers can't show a PDF inside a page, so when the site is built, every
# PDF used as an image becomes a PNG of its first page (or another page:
# plot.pdf#page=2). The PDF itself stays as it is, so links to it still work.
#
# Needs pdftoppm, from poppler:
#   your Mac:        brew install poppler
#   GitHub Actions:  installed by .github/workflows/jekyll.yml
# Converted pictures are kept in .jekyll-cache/pdf-images, so a PDF is only
# converted again when it changes.
#
# You shouldn't need to edit this file.

require "digest"
require "fileutils"
require "open3"

module PdfImages
  RESOLUTION = 200   # pixels per inch: sharp on screens, still small files
  IMG = /(<img\b[^>]*?\bsrc=")([^"#]+?\.pdf)(?:#page=(\d+))?(")/i

  @jobs = {}
  @warned = false

  class << self
    attr_reader :jobs

    def reset
      @jobs = {}
    end

    # Point each <img src="...pdf"> at the PNG it will become.
    def rewrite(doc, site)
      return unless doc.output.is_a?(String) && doc.output.match?(/\.pdf/i)

      base = site.config["baseurl"].to_s.chomp("/")
      page_url = doc.url.to_s
      page_dir = page_url.end_with?("/") ? page_url : File.dirname(page_url) + "/"

      doc.output = doc.output.gsub(IMG) do
        whole = Regexp.last_match(0)
        before, src, page, after = $1, $2, ($3 || "1").to_i, $4
        next whole if src.match?(%r{\A([a-z]+:)?//}i)   # a PDF on another site

        path = src.start_with?("/") ? src.delete_prefix(base) : page_dir + src
        path = File.expand_path(path, "/")              # tidies ./ and ../
        suffix = page == 1 ? ".png" : "-page#{page}.png"
        pdf = File.join(site.source, path)

        unless File.file?(pdf)
          Jekyll.logger.warn "PDF figure:", "#{src} not found (on #{page_url})"
          next whole
        end

        @jobs[File.join(site.dest, path + suffix)] = [pdf, page]
        "#{before}#{src}#{suffix}#{after}"
      end
    end

    # Make the PNGs (or reuse them from the cache) once the site is written.
    def convert(site)
      return if @jobs.empty?

      cache = File.join(site.source, ".jekyll-cache", "pdf-images")
      FileUtils.mkdir_p(cache)

      @jobs.each do |png, (pdf, page)|
        key = Digest::SHA1.file(pdf).hexdigest
        cached = File.join(cache, "#{key}-p#{page}-r#{RESOLUTION}.png")
        unless File.file?(cached)
          _out, err, status = Open3.capture3(
            "pdftoppm", "-png", "-r", RESOLUTION.to_s, "-f", page.to_s, "-l", page.to_s,
            "-singlefile", pdf, cached.delete_suffix(".png")
          )
          unless status.success? && File.file?(cached)
            Jekyll.logger.error "PDF figure:", "couldn't convert #{File.basename(pdf)}: #{err.strip}"
            next
          end
        end
        FileUtils.mkdir_p(File.dirname(png))
        FileUtils.cp(cached, png)
      end
    rescue Errno::ENOENT
      unless @warned
        Jekyll.logger.error "PDF figure:", "pdftoppm isn't installed, so PDF figures won't show."
        Jekyll.logger.error "", "On a Mac, run:  brew install poppler   then restart the server."
        @warned = true
      end
    end
  end
end

Jekyll::Hooks.register :site, :pre_render do |_site|
  PdfImages.reset
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  PdfImages.rewrite(doc, doc.site)
end

Jekyll::Hooks.register :site, :post_write do |site|
  PdfImages.convert(site)
end
