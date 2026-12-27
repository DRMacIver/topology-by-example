---
name: Testing common image points two maps at a time
kind: general
concerns:
  properties: [arc-connected, compact, connected]
status: lean
lean: TopologyByExample.Dendroids.commonImage_nonempty
---
## Statement

For any family of continuous maps from a nonempty compact connected
space $Y$ into a [dendroid](dendroid-endpoints-exist.md) $X$, the
images have a common point if and only if any two intersect.

## Proof

*Given a common point*, it lies in each pair of images.

*Given pairwise intersections*, each image is a subcontinuum,
hence closed and arc convex. Indeed its intersection with the
arc between any two of its points is connected and contains both
ends. Apply the [closed Helly property](dendroid-helly.md).
$\blacksquare$
