---
name: A circle retract in dimension at most one
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.circle_retract_of_no_cutPoint
---
## Statement

Let $X$ be a nondegenerate connected locally path connected normal Hausdorff
space of [covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ has no [cut point](../properties/has-cut-point.md), the
[circle](../spaces/circle/index.md) is a retract of $X$.

## Proof

There is a [continuous injection](no-cut-point-contains-circle.md) from the
circle into $X$. Compactness and the Hausdorff property make this a closed
embedding. Its inverse [extends](circle-extension-dimension-one.md) from
the image to a continuous map on $X$, giving the desired retraction.
$\blacksquare$
