---
layout: project
title: "GraspPrior: Learning Dexterous Grasps from Human Video"
short_title: GraspPrior
venue: Example Conference 2027
authors: "Nathan Gu, [A. Advisor](https://example.com)"
links:
  - label: Paper
    url: https://arxiv.org/abs/0000.00000
  - label: Code
    url: https://github.com/nayugu
  - label: Video
    url: https://youtu.be/example
---

<!-- EXAMPLE RESEARCH PAGE: how a paper you led looks as a project page.
     Make one only for a paper where you're the first author with a major
     contribution; for other papers, add a Research entry in _data/work.yml
     that links to the lab's page or the paper. Everything here is made up.
     Local only (listed under local_only in _config.yml). -->

![The robot hand imitating a human grasp](sample-wide.jpg)
*Every grasp the robot tries starts from one it saw a person make.*

## Overview

Robot hands are hard to teach: every new object needs new demonstrations. GraspPrior learns where and how to grasp from ordinary videos of people handling objects, then turns that into a starting point the robot refines on its own. On 40 household objects it never saw in training, it succeeds **2.1×** as often as a grasp planner without the human prior.

The author line, venue, and buttons above work like a paper's: the first author is listed first, and names can link to people's pages.

## Results

All results are on 40 objects held out from training, 10 attempts each, on the real robot.

![First sample](sample-a.jpg) ![Second sample](sample-b.jpg)
*Grasps without the prior (left) and with it (right).*

| Method | Success (%) |
|:---|---:|
| Grasp planner | 31.0 |
| Planner + human prior (ours) | **65.5** |

*Grasp success over 400 real attempts. Higher is better.*

## Approach

![Plots](sample-pages.pdf#pages)
*The method, one stage per page.*

The prior comes from video alone: no robot data is needed until the final refinement step, which is why a few minutes of practice per object is enough.

## Conclusion

GraspPrior shows that ordinary human video carries enough about grasping to give a robot a strong head start. It still fails on thin, flat objects that people slide off tables before picking up, a motion the prior never sees.

## Citation

```bibtex
@inproceedings{gu2027graspprior,
  title     = {GraspPrior: Learning Dexterous Grasps from Human Video},
  author    = {Gu, Nathan and Advisor, A.},
  booktitle = {Example Conference},
  year      = {2027}
}
```

{% appendix More results %}
![A wide sample](sample-wide.jpg)
*Extra results go here.*
{% endappendix %}
