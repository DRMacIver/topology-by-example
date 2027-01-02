---
name: 'Asphericity from closed specialisations in the absence of Cantor copies'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, '~contains-cantor-set']
conclusion: aspherical
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.aspherical
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

[Each path component has a focal point](no-cantor-closed-point-components.md), so its identity
map is [homotopic to a constant](pointwise-specialisation-homotopy.md).
Every based map from a sphere of dimension at least two takes values
in the path component of the basepoint. There the corresponding homotopy
group vanishes by contractibility, so its class also vanishes in $X$. $\blacksquare$
