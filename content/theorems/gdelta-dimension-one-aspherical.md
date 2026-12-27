---
name: Asphericity in dimension one with Gδ points
kind: implication
hypotheses: [dim-at-most-one, gdelta-points]
conclusion: aspherical
status: lean
lean: TopologyByExample.CurveGdelta.aspherical
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

The [monotone–light factorisation](gdelta-dimension-one-factorisation.md)
of each map from a compact metrizable locally connected space to $X$
gives an intermediate Hausdorff space of dimension at most one. The
[compact factorisation test](compact-curve-test-homotopy.md) now gives
$\pi_j(X,x)=0$ for every $x\in X$ and every $j\ge 2$. $\blacksquare$
