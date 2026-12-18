---
name: The fixed-point property survives cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.fixed-point-property, result.fixed-point-property]
status: lean
lean: TopologyByExample.CocountableAt.fixedPoint
lean_proof: "fun hc hm h ↦ by let := hc; let := hm; let := h; exact (TopologyByExample.CocountableAt.fixedPoint (p := Classical.choice))"
---
## Statement

If a [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space $X$ has the
[fixed-point property](../properties/fixed-point-property.md),
so does its [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$.

## Proof

A continuous self-map of $\mathcal{C}(X)$ is continuous as a map
$X\to\mathcal{C}(X)$ because the identity in that direction is continuous.
Since $X$ is metrizable it is sequential. Thus the map is also
[continuous as a self-map of $X$](cocountable-coarsening-maps.md),
so has a fixed point. $\blacksquare$
