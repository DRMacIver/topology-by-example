---
name: Torsion-free homology in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveGdelta.homology_torsionFree
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

This is the torsion assertion of the
[integral homology theorem](gdelta-dimension-one-homology.md), which also
gives vanishing above degree one. $\blacksquare$
