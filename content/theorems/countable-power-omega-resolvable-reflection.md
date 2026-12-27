---
name: "An ω-resolvable countable power of a nonempty space requires two points"
kind: transfer
operator: countable-power
clauses:
  - [~result.omega-resolvable, arg1.nondegenerate]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_countablePower
---
## Statement

If $X$ is nonempty and its [countable power](../operators/countable-power.md)
is [ω-resolvable](../properties/omega-resolvable.md), then $X$ is [nondegenerate](../properties/nondegenerate.md).

## Proof

A singleton has singleton power, whereas
[every nonempty open subset of an ω-resolvable space is infinite](omega-resolvable-infinite-open.md). $\blacksquare$
