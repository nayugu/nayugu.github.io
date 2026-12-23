---
layout: project
title: "LURN: Lightweight Uncertainty-Aware Refinement of Semi-Global Matching"
venue: Northeastern University, CS 5330, Fall 2026
links:
  - label: Report
    url: lurn_report.pdf
  - label: Code
    url: https://github.com/nayugu/sgm-refine
---

![SGM's errors and LURN's corrections on a KITTI scene](figures/teaser.png)
*Error before and after LURN on a KITTI driving scene. Warmer = larger error.*

## Overview

The goal is to estimate depth from two images (a problem known as stereo) for cars and robots. Deep stereo methods are highly accurate but heavy. Classical methods are often used instead because they are very fast. However, they make predictable mistakes, and they don't tell you where, so an incorrect depth prediction can look exactly like a right one.

This project leverages the fact that classical methods are mostly correct: instead of solving stereo from scratch, as deep stereo methods do, it *refines* the output of a classical method.

LURN is a small network that refines a landmark classical method, SGM. Its corrected depth predictions have **46%** fewer large errors than SGM's. At the same time, it tells you which pixels are likely wrong: removing the 20% most uncertain pixels removes **92%** of its errors. LURN remains fast, adding only **6%** to SGM's runtime on a GPU.

I completed this project solo, as a sophomore, in a graduate [computer vision course](/coursework.html#cs5330) that expected teams of two. It was selected as one of the four most innovative projects out of 48.

## Results

All results are on KITTI 2015, a driving dataset whose true depth comes from
LiDAR, comparing LURN with SGM both before and after its standard cleanup.

### Does it fix SGM's mistakes?

![Error comparison on two KITTI scenes](figures/errors_grid.pdf)
{: width="90%"}
*Figure 1. Two KITTI scenes. Middle rows: error of raw SGM, post-processed SGM, and LURN (warmer is larger). Bottom: pixels LURN fixed (blue) and broke (red).*

LURN's predictions have visibly fewer errors than SGM's, as we can see in the bottom row. It fixes far more pixels (in blue) than it breaks (in red).

| Method | D1 (%) | bad-3 (%) | EPE (px) |
|:---|---:|---:|---:|
| Raw SGM | 14.64 | 14.88 | 3.68 |
| Post-processed SGM | 13.15 | 13.37 | 3.34 |
| LURN (ours) | **7.08** | **7.36** | **1.46** |
{: width="65%"}

*Table 1: Errors on the KITTI 2015 validation split (43 scenes). D1 and bad-3: share of pixels that are badly wrong. EPE: average error in pixels. Lower is better.*

On all three disparity metrics, LURN roughly halves the error of both raw and post-processed SGM.

### Does it know where it's wrong?

![True error vs predicted uncertainty](figures/error_vs_uncertainty.pdf)
{: width="90%"}
*Figure 2. LURN's actual error (middle) and predicted uncertainty (bottom); warmer is larger. Where they match, LURN knows where it's wrong.*


The middle row shows where LURN was actually wrong; the bottom row shows
where it expected to be wrong. The two match closely.

To measure this quantitatively, each method ranks pixels from least to most trustworthy, and
AUSE integrates how far that ranking is from a perfect answer into one number (lower is better).

LURN's uncertainty $b$ comes far closer than SGM's left-right check: 0.22
versus 0.52 pixels in average error, and 0.40 versus 2.65 points in badly
wrong pixels.

## Approach

LURN was designed around three goals:

1. **Accurate, dense depth maps.** SGM is already right for about 85% of pixels, so rather than predicting depth from scratch, LURN only corrects what SGM gets wrong. The locality of those errors makes a CNN a natural choice.
2. **Low computational cost.** This mainly comes from the premise: SGM has already done the expensive part, matching, so LURN skips it entirely. This allows LURN to stay small, at about 105k parameters.
3. **Uncertainty awareness.** LURN is trained with a Laplace NLL loss, which makes the uncertainty directly interpretable. It is also produced in a single pass, by a convolutional head.

There is more to it than fits here, detailed in the [report](lurn_report.pdf). I highly recommend reading it if you want more information!

## Conclusion

LURN has three main limitations:

1. **It is slower than SGM on a CPU.** Its speed depends on running the network on a GPU.

2. **It struggles with fine detail.** LURN reliably finds the regions where errors are likely, but it has trouble isolating which individual parts need fixing. In the example below, it correctly predicted that the side of the car contained many errors, but its correction to the side mirror broke a prediction SGM had gotten right.

   ![Raw SGM](figures/car-raw-sgm.png) ![LURN](figures/car-lurn.png)
   {: width="60%"}

   *Figure 3. Error on a car's side, before (raw SGM, left) and after (LURN, right). Warmer = larger error. The mirror, correct before, is wrong after.*

3. **Deep stereo methods are far more accurate.** RAFT-Stereo, for example, reaches 1.96% D1 on KITTI's test set, albeit at a much higher computational cost.

Giving LURN the right image too could improve fine detail, since it could then check its corrections against both views. Finally, the core idea, refining a fast but imperfect estimate and predicting where to trust it, is not specific to stereo. Applying it to other per-pixel tasks, like optical flow or depth completion, is a natural next step.

{% appendix %}

![LURN model architecture](figures/pipeline.pdf)
*LURN takes SGM's depth map, its mask of rejected pixels, and the left image, and outputs a correction and an uncertainty for every pixel.*

| Ranking | AUSE EPE (px) | AUSE D1 (%) |
|:---|---:|---:|
| Predicted $b$ (ours) | **0.219** | **0.40** |
| Left-right check | 0.523 | 2.65 |
| Random | 1.131 | 6.66 |

*AUSE, how far each way of ranking pixels is from a perfect ranking. Lower is better.*

![Per-scene errors, LURN vs. raw SGM](figures/per_scene_d1.pdf)
*Per-scene errors on the 43 validation scenes, LURN vs. raw SGM. Points below the diagonal are scenes LURN improves; LURN outperforms SGM on all three metrics for every scene.*

![Accuracy and runtime vs. network width](figures/width_tradeoff.pdf)
*Network width trade-off. (a) D1 vs. compute for 16, 32, and 64 channels. (b) Runtime of SGM plus refinement on GPU and CPU; 32 channels is the default.*

{% endappendix %}