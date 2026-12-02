# nayugu.github.io
Personal website.

## Editing

| To change…                         | Edit                                   |
|------------------------------------|----------------------------------------|
| Work page (project cards, research)| `_data/work.yml`                       |
| A project's write-up               | `projects/<name>.md`                   |
| Add a new project page             | copy `projects/_template.md`           |
| About page                         | `index.md`                             |
| Add / change a course              | `_data/courses.yml`                    |
| Coursework settings (current term, sections, order) | `_data/coursework.yml` |

Push to `main` and GitHub Pages rebuilds the site.

Running locally (`bundle exec jekyll serve`) the Coursework page also shows
planned courses under a "Local preview" banner; the live site never does.
