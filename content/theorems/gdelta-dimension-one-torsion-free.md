---
name: Torsion-free fundamental groups in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CurveGdelta.torsionFree
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

By [monotone–light factorisation](gdelta-dimension-one-factorisation.md),
maps from compact metrizable locally connected spaces into $X$ factor
through Hausdorff spaces of dimension at most one. The
[compact factorisation test](compact-curve-test-homotopy.md) transfers
torsion-freeness of their fundamental groups to $X$. $\blacksquare$
