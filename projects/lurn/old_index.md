---
# ================================================================
#  NEW PROJECT PAGE
# ================================================================
#  1. Copy this whole folder and rename the copy, e.g. projects/drone-landing/
#     (folders starting with _ like this one are never published).
#  2. Add a card in _data/work.yml:
#        - title: "Drone Landing"
#          summary: "One line about it."
#          link: /projects/drone-landing/
#          image: hero.jpg          # optional, a file in this folder
#     The page's heading and summary come from that card.
#  3. Write below. Keep images and videos in this same folder.
#  4. Preview: run these in Terminal, then open http://localhost:4000
#     (the page reloads as you save; Ctrl+C stops the server).
#        cd path/to/nayugu.github.io      # your local copy of this repo
#        export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
#        bundle exec jekyll serve --livereload
#
#  The example page (localhost:4000/projects/example/) shows all of it rendered.
# ================================================================
layout: project
title: "LURN: Lightweight Uncertainty-Aware Refinement of Semi-Global Matching"        # the browser-tab title
# Under the title, like a paper's venue: where and when (course, lab, or event)
venue: Northeastern University, CS 5330, Fall 2026
# Only for a project with collaborators (you first, as first author):
# authors: Nathan Gu, Jane Doe
links:                    # optional links under the title
  - label: Report
    url: lurn_report.pdf

---

{% comment %} ------------- CHEAT SHEET (delete when done) -------------

THE PAGE, LIKE A SHORT PAPER: a teaser, then Overview, Problem, Approach,
  Results, Conclusion. Each section answers one question a skeptical
  reader has (see the prompts below). Small projects can drop or merge
  sections; always keep Overview and Results, and put the result first.

BEFORE YOU WRITE (the structure is decided before the sentences)

  1. The message: one sentence on what you did and why it matters, and two
     or three claims, each backed by a specific result. Everything on the
     page serves these.
  2. The teaser: the one picture or clip that shows the whole idea. Someone
     who sees only that should understand the project.
  3. The evidence: list every figure and table, each with the question it
     answers.
  4. The outline: one sentence per planned paragraph, under each heading.
     If the outline alone tells the story, the page will too.

FIVE RULES

  1. Every claim points to evidence: a number, a figure, or a demo.
  2. Every number says what it's compared against, how it's measured, and
     under what conditions.
  3. Every design choice names the alternative you didn't take, and why.
  4. Explain why, not just what: after each result, a sentence on what
     causes it.
  5. Show a failure; don't just mention one. Falling short of a strong
     baseline is fine when you explain where and why.

AFTER A DRAFT: reread it in passes: structure (does each section do its
  job?), then clarity (read it aloud), then precision (the same term for the
  same thing, every number checked). Then have someone read it cold: where
  they get confused is the most useful feedback you'll get.

FORMATTING: **bold** only the key result numbers, *italic* for captions,
  `code` for literal names (files, functions, parameters), $x$ for symbols.

MATH (like LaTeX)
  Inline:   $e^{i\pi} + 1 = 0$
  Display:  put $$ on its own line, the equation, then $$ again:
              $$
              \dot{x} = Ax + Bu
              $$
  A real dollar sign: \$   ("$5 or $10" is fine as is)

IMAGE (put the file in this folder)
  ![What it shows](photo.jpg)
  *Optional caption: an italic line right under the image. Write it to stand
  on its own: someone skimming only the pictures should get the point.*

IMAGE SIZE (default is the full column width; any image scales up or down)
  ![Icon](icon.png){: width="200"}          200 pixels wide, height follows
  ![Icon](icon.png){: width="50%"}          half the column
  ![Icon](icon.png){: height="120"}         120 pixels tall, width follows
  ![Icon](icon.png){: width="300" height="80"}   exact box (can stretch it)
  ![Icon](icon.png){: width="200" .pixel}   tiny pixel art: stays crisp, not blurry

KEEP MEDIA SMALL: resize photos (about 2400 px on the long side is plenty)
  and use MP4 for video, so pages load fast. GitHub rejects files over 100 MB.

VIDEO (an .mp4 file in this folder)
  <video src="demo.mp4" controls></video>
  *Optional caption.*
  Videos play by themselves, muted and looping, while they're on screen, and
  pause when scrolled away (controls let the reader unmute). For a video
  that should wait for a click, like one with narration:
  <video class="manual" src="talk.mp4" controls></video>

SIDE BY SIDE (images or short clips)
  {% include row.html images="a.jpg, b.jpg" caption="Optional caption." %}

YOUTUBE (for longer videos; unlisted works)
  {% include youtube.html link="<https://youtu.be/>..." caption="Optional caption." %}

LINKS (buttons under the title: code, report, video): set links: in the
  front matter at the top of this file. Link to the GitHub repo for code
  rather than pasting it here.

APPENDIX (optional: a collapsed row at the very end, for deep-dive material
  like the full model, extra plots, or derivations; the words after
  "appendix" are a gray hint of what's inside). Normal Markdown goes inside:
  {% appendix Full model · Extra results %}
  ![Full model](model-full.png)
  *Click the image to see it full size.*
  {% endappendix %}

------------------------------------------------------------ {% endcomment %}

{% comment %} TEASER (no heading): one picture or 5-10 s of video that shows it
  working, before any text. Put the file in this folder and move a line like
  this below the comment:
  <video src="demo.mp4" autoplay muted loop playsinline></video>
{% endcomment %}

## Overview

{% comment %} What is it, and did it work? 3-4 sentences built from your
  message: the problem, your approach in one sentence, the headline result
  with a number and what it's compared against, and your role if it wasn't
  solo. Someone who stops reading here should know what you did and how
  well it worked. {% endcomment %}

  Two cameras can measure depth the way two eyes do: by comparing where each
  point appears in the left and right images. Semi-Global Matching (SGM), a fast
  classical method used in cars and robots, gets this right for most pixels, but makes predictable mistakes. Deep
  networks are far more accurate, but much heavier. LURN sits in between: a
  small network that fixes SGM's mistakes instead of throwing them away, and
  says how confident it is about every pixel.

  On the KITTI driving benchmark, LURN has 46% fewer badly wrong pixels than SGM
  with its standard cleanup, while adding only about 6% to the running time with
  the network on a GPU. Its confidence also finds errors far better than SGM's
  own consistency check.

  This was a solo project, selected as one of the course's four most innovative projects
  among 48 teams.

## Problem

{% comment %} Why does it matter, and why is it hard? What existing approaches
  (or the obvious solution) do, the specific gap they leave, and what you
  set out to do about it. {% endcomment %}

  Deep stereo networks are accurate but heavy, so robots and cars often still use classical methods. A landmark example is Semi-Global Matching, or SGM for short. It is fast and mostly accurate. But it has two problems:
  
  First, it makes predictable mistakes on textureless regions, reflective surfaces, and at occlusions (parts that only one camera can see).

  ![SGM's mistakes](figures/presentation/sgm-error.png)
  *SGM's mistakes: warmer = larger mistake*
  
  Second, it cannot tell you where those mistakes are. SGM throws out pixels it considers unreliable, which creates holes, and importantly, every remaining pixel is expected to be correct, even though many wrong pixels still remain! Undetected errors like this are dangerous in cars.

  ![Holes in SGM's output](figures/presentation/sgm-holes.png)
  *Red = hole in SGM's output*

  Therefore, given a pair of images, we have two goals for our output:

  1. Predict a corrected disparity map with no holes
  2. Estimate a per-pixel uncertainty, a measure of which pixels you can trust

## Approach

{% comment %} How does it work, and why should it work? Start with one overview
  figure and a short paragraph walking through it. Then the intuition: why
  this should beat the baseline or the obvious solution. Then each key
  design choice, one ### each, named after the choice: what you chose, the
  alternative you didn't, and why (with evidence where you have it). {% endcomment %}

  Given a rectified stereo pair, SGM outputs a disparity map and a boolean mask marking invalid pixels. Our baseline, SGM's classical post-processing, applies a stricter filter on the disparity map and throws out more pixels.

  LURN replaces the post-processing step. It takes SGM's output and the left image as input, and produces a correction and uncertainty. 

  ![LURN model architecture](figures/pipeline.pdf)

## Results

{% comment %} How do you know it worked? First the setup (data, hardware, or
  test conditions), the baseline (a prior method, a requirement, or your
  previous version), the metric, and the questions the results answer
  (e.g. "Does it beat the baseline? Where? Which choices matter?"). Then one

### per question: a figure or small table, the key numbers in **bold**

  and a sentence on why. Include at least one case where it fails. {% endcomment %}

## Conclusion

{% comment %} What does it show, and where does it stop? What the work shows,
  in a sentence or two, without repeating the Overview. Then where it stops
  working and why (show a failure if you can), and what it would take to go
  further. A short paragraph that closes the page. {% endcomment %}

{% comment %} Optional: deep-dive material in an appendix (see the cheat sheet). {% endcomment %}

The most prominent limitation of LURN is that it doesn't handle fine detail well. It can flag error-prone regions but has trouble with
