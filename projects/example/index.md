---
layout: project
title: Example page
summary: Everything a project page can do. Only visible on your local preview.
venue: Northeastern University, CS 5330, Fall 2026
links:
  - label: Report
    url: sample-wide.jpg
  - label: Code
    url: https://github.com/nayugu
  - label: Video
    url: "#results"
---

<!-- EXAMPLE PAGE: a reference for writing project pages. Each example shows
     the Markdown to write, then what it looks like. It's listed under
     local_only in _config.yml, so it shows at localhost:4000/projects/example/
     but is never published to the live site. -->

## Overview

This is plain Markdown: **bold**, *italic*, [a link](https://github.com/nayugu), and `inline code`.
Math works the way it does in LaTeX: the controller drives the error $e_t = x_t - x^\ast$ to zero.
Dollar amounts like $5 or $10 stay plain text.

### One image

```markdown
![A wide sample image](sample-wide.jpg)
*An italic line right under an image becomes its caption.*
```

![A wide sample image](sample-wide.jpg)
*An italic line right under an image becomes its caption, and it can have math too: $\theta \in [0, 2\pi)$.*

### Image size

```markdown
![A smaller image](sample-a.jpg){: width="200"}
```

![A smaller image](sample-a.jpg){: width="200"}
*Any size you want: `{: width="200"}` right after the image.*

## Results

### Side by side

Images on one line sit side by side, on phones too, at the same height.

```markdown
![First](sample-a.jpg) ![Second](sample-b.jpg)
*Two images on one line.*
```

![First sample](sample-a.jpg) ![Second sample](sample-b.jpg)
*Two images on one line.*

### Different shapes

A wide image and a square one still line up at the same height.

```markdown
![Wide](sample-wide.jpg) ![Square](sample-a.jpg)
*Different shapes, same height.*
```

![Wide sample](sample-wide.jpg) ![Square sample](sample-a.jpg)
*Different shapes, same height.*

### Stacked on phones

A style line under the images changes how they show. `{: .stack}` keeps them side by side on a computer, one above the other on a phone (narrow your window to see it).

```markdown
![Wide](sample-wide.jpg) ![Square](sample-b.jpg)
{: .stack}
*Side by side here, stacked on a phone.*
```

![Wide sample](sample-wide.jpg) ![Square sample](sample-b.jpg)
{: .stack}
*Side by side here, stacked on a phone.*

### Slides

`{: .slides}` shows the images one at a time, with arrows. Click the figure and use the arrow keys, or swipe on a phone.

```markdown
![One](sample-a.jpg) ![Two](sample-b.jpg) ![Three](sample-wide.jpg)
{: .slides}
*One at a time.*
```

![First sample](sample-a.jpg) ![Second sample](sample-b.jpg) ![Wide sample](sample-wide.jpg)
{: .slides}
*One at a time.*

### Video

```markdown
<video src="sample-clip.mp4" controls></video>
*Captions work under videos too.*
```

<video src="sample-clip.mp4" controls muted playsinline></video>
*Captions work under videos too.*

### Table

```markdown
| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |

*An italic line after a blank line is the table's caption.*
```

| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |

*An italic line after a blank line is the table's caption.*

### A narrower table

A small table can be narrower than the column, centered, with a size line right under it (phones still show it full width):

```markdown
| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |
{: width="55%"}

*Caption, as usual.*
```

| Method   | Error (%) |
|:---------|----------:|
| Baseline | 13.15     |
| Mine     | **7.08**  |
{: width="55%"}

*A table at 55% of the column, centered.*

## Approach

### PDF figures

PDFs straight from a paper work like any image; they become pictures when the site is built.

```markdown
![A plot](sample-pages.pdf)
```

![A sample plot](sample-pages.pdf)
*A PDF shows its first page.*

```markdown
![A plot](sample-pages.pdf#page=2)
```

![A sample plot, page 2](sample-pages.pdf#page=2)
*Or any page you choose.*

```markdown
![Plots](sample-pages.pdf#pages)
```

![Three sample plots](sample-pages.pdf#pages)
*Every page, as slides.*

```markdown
![Plots](sample-pages.pdf#pages=2-3)
```

![Two sample plots](sample-pages.pdf#pages=2-3)
*Or just some pages.*

### Math, lists, and code

Display math goes on its own lines between double dollar signs:

$$
\min_{u_{0:T-1}} \; \sum_{t=0}^{T-1} \left( x_t^\top Q\, x_t + u_t^\top R\, u_t \right)
\quad \text{s.t.} \quad x_{t+1} = A x_t + B u_t
$$

- Lists work, with math inside: $Q \succeq 0$, $R \succ 0$
- Numbered lists too: start lines with `1.`

```python
# Code blocks get syntax highlighting, and $signs$ in code are left alone.
def lqr_cost(x, u, Q, R):
    return x @ Q @ x + u @ R @ u
```

## Conclusion

> Block quotes work for a key takeaway.

{% appendix Full model · Extra results %}
The appendix is for curious readers: the full model, extra plots, derivations.
Code and report links go in the buttons under the title instead.

![The full model, too detailed to read at column width](sample-wide.jpg)
*Click the image to see it full size.*
{% endappendix %}
