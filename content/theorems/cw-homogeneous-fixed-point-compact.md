---
name: A homogeneous CW-complex with the fixed-point property is compact
kind: implication
hypotheses: [cw-complex, homogeneous, fixed-point-property]
conclusion: compact
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_fixedPointProperty_compact
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md) with the
[fixed-point property](../properties/fixed-point-property.md) is
[compact](../properties/compact.md).

## Proof

Such a complex is of [second category](cw-fixed-point-second-category.md),
hence has [Euclidean charts](cw-homogeneous-second-category-charts.md)
and is locally compact. It is connected, since otherwise interchanging
the two sides of a separation by a map constant on each would give a
fixed-point-free map. A connected locally compact CW-complex that is
not compact [fails the fixed-point property](cw-complex-connected-locally-compact-not-compact-implies-not-fixed-point-property.md).
$\blacksquare$
