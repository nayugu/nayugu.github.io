# nayugu.github.io
Personal website.

## Editing

| To change…                         | Edit                                   |
|------------------------------------|----------------------------------------|
| Work page (project cards, research)| `_data/work.yml`                       |
| A project's write-up               | `projects/<name>/index.md`             |
| Add a new project page             | copy the folder `projects/_template/`  |
| About page                         | `index.md`                             |
| Add / change a course              | `_data/courses.yml`                    |
| Coursework settings (current term, sections, order) | `_data/coursework.yml` |

Push to `main` and GitHub Pages rebuilds the site.

## Writing a project page

Each project is a folder in `projects/` holding `index.md` and its images and
videos. Write in Markdown; math works as in LaTeX (`$x$`, `$$ … $$`); an
italic line under an image is its caption. The cheat sheet is in
`projects/_template/index.md`, and `projects/example/` shows it all rendered
(on your local preview only; it is never published).

## Coursework

Running locally (`bundle exec jekyll serve`) the Coursework page also shows
planned courses under a "Local preview" banner; the live site never does.

## Sharing changes

This site and Matthew's run on the same machinery: the layouts, styles,
plugins, the page template and the example pages (listed in `shared.txt`).
Improve it on either site, and the other brings the change in with:

    ./share                 # what differs on the other site (changes nothing)
    ./share from matthew    # bring in Matthew's versions of the shared files

Only the files in `shared.txt` are touched; your content and settings stay
yours, and the examples get your name. Nothing is committed: look over the
changes (`git diff`), restart the server, and commit them yourself. It's
easiest to keep shared improvements in their own commits, so they're clear
to the other person.
