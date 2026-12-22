---
name: Spaces with at most three points have finite fundamental groups
kind: implication
hypotheses: [~at-least-four-points]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.SmallHomotopy.finite
---
## Statement

If $X$ has fewer than [four points](../properties/at-least-four-points.md),
its [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

The [vanishing of positive homotopy groups](small-spaces-positive-homotopy.md)
in degree one gives a group of order one at each basepoint. $\blacksquare$
