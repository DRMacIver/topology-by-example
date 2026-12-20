---
name: Total path disconnectedness survives cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.totally-path-disconnected, result.totally-path-disconnected]
status: lean
lean: TopologyByExample.CocountableAt.totallyPathDisconnected
lean_proof: "fun hc hm hd ↦ by let := hc; let := hm; let := hd; exact (TopologyByExample.CocountableAt.totallyPathDisconnected (p := Classical.choice))"
---
## Statement

If a [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space $X$ is
[totally path disconnected](../properties/totally-path-disconnected.md),
so is its [cocountable coarsening](../operators/cocountable-coarsening.md).

## Proof

The unit interval is metrizable and hence sequential. Every path
in the coarsening [is a path in $X$](cocountable-coarsening-maps.md),
so its endpoints coincide. $\blacksquare$
