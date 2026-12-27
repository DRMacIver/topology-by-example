---
name: Fixed points in the global cocountable coarsening
kind: general
concerns:
  properties: [sequential, unique-sequential-limits, fixed-point-property]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.fixedPoint
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
so does its [global cocountable coarsening](../operators/global-cocountable-coarsening.md)
$\mathcal G(X)$.

## Proof

A continuous self-map of $\mathcal G(X)$ preserves all convergent
sequences with their limits in $X$ by
[preservation of convergence](global-cocountable-coarsening-sequences.md).
Since $X$ is sequential, the map is continuous on $X$, so it fixes
a point. $\blacksquare$
