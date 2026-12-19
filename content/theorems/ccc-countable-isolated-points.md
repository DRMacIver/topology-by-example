---
name: The countable chain condition bounds the number of isolated points
kind: general
concerns:
  properties: [countable-chain-condition, has-isolated-point]
status: lean
lean: TopologyByExample.DispersionIsolated.countable_of_ccc
---
## Statement

A space satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has at most countably many [isolated points](../properties/has-isolated-point.md).

## Proof

The singletons of isolated points form a pairwise disjoint family of nonempty
open sets. Hence this family is countable. $\blacksquare$
