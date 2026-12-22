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

<!-- EXAMPLE PAGE: a reference for writing project pages. It's listed under
     local_only in _config.yml, so it shows at localhost:4000/projects/example/
     but is never published to the live site. -->

## Overview

This is plain Markdown: **bold**, *italic*, [a link](https://github.com/nayugu), and `inline code`.
Math works the way it does in LaTeX: the controller drives the error $e_t = x_t - x^\ast$ to zero.
Dollar amounts like $5 or $10 stay plain text.

![A wide sample image](sample-wide.jpg)
*An italic line right under an image becomes its caption, and it can have math too: $\theta \in [0, 2\pi)$.*

![A smaller image](sample-a.jpg){: width="200"}
*Any size you want: `{: width="200"}` right after the image.*

## Method

Display math goes on its own lines between double dollar signs:

$$
\min_{u_{0:T-1}} \; \sum_{t=0}^{T-1} \left( x_t^\top Q\, x_t + u_t^\top R\, u_t \right)
\quad \text{s.t.} \quad x_{t+1} = A x_t + B u_t
$$

- Lists work, with math inside: $Q \succeq 0$, $R \succ 0$
- Numbered lists too: start lines with `1.`

{% include row.html images="sample-a.jpg, sample-b.jpg" caption="Two images side by side, from one line." %}

## Results

A video from the page's folder:

<video src="sample-clip.mp4" controls muted playsinline></video>
*Captions work under videos too.*

```python
# Code blocks get syntax highlighting, and $signs$ in code are left alone.
def lqr_cost(x, u, Q, R):
    return x @ Q @ x + u @ R @ u
    # more comments; testing a lonnnnnnnnnnnnngggggggggggggggggggg commmmmmmmmmmmmmmemeeeeeeeeennnnnnnnnnnnnttttttttttttttttt
```

## What I learned

> Block quotes work for a key takeaway.

{% appendix Full model · Extra results %}
The appendix is for curious readers: the full model, extra plots, derivations.
Code and report links go in the buttons under the title instead.

![The full model, too detailed to read at column width](sample-wide.jpg)
*Click the image to see it full size.*
{% endappendix %}
