---
name: Spaces with at most three points have torsion-free fundamental groups
kind: implication
hypotheses: [~at-least-four-points]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.SmallHomotopy.torsionFree
---
## Statement

If $X$ has fewer than [four points](../properties/at-least-four-points.md),
its [fundamental groups are torsion-free](../properties/torsion-free-fundamental-group.md).

## Proof

Each fundamental group is [trivial](small-spaces-positive-homotopy.md),
so there is no nonidentity element of finite order. $\blacksquare$
