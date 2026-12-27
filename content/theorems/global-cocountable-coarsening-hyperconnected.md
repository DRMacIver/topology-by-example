---
name: Hyperconnectedness after global cocountable coarsening
kind: general
concerns:
  properties: [hyperconnected, countable]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.hyperconnected
---
## Statement

The [global cocountable coarsening](../operators/global-cocountable-coarsening.md)
of any uncountable space is [hyperconnected](../properties/hyperconnected.md).

## Proof

The complement of the intersection of two nonempty open sets
is the union of two countable sets and therefore cannot cover the
space. $\blacksquare$
