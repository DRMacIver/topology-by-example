---
name: Integral homology in dimension one with Gδ points
kind: general
concerns:
  properties: [dim-at-most-one, gdelta-points, torsion-free-homology]
status: lean
lean: TopologyByExample.CurveGdelta.homology
---
## Statement

If $X$ has [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md), then $H_j(X;\mathbb Z)$
is torsion-free in every degree and is zero for $j\ge 2$.

## Proof

Every map from a compact metrizable space to $X$
[factors through a compact metrizable space of dimension at most one](gdelta-dimension-one-factorisation.md).
This applies in particular when the domain is locally connected, as required
by the [compact factorisation test](compact-curve-test-homotopy.md).
The homology conclusion of that test gives both assertions. $\blacksquare$
