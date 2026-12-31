---
name: Global cocountable coarsening preserves injective path connectedness
kind: transfer
operator: global-cocountable-coarsening
rule: all-implies
property: injectively-path-connected
status: lean
lean: TopologyByExample.CocountableOpens.injectivelyPathConnected
---
## Statement

The [global cocountable coarsening](../operators/global-cocountable-coarsening.md)
of an [injectively path connected](../properties/injectively-path-connected.md)
space is injectively path connected.

## Proof

Between any two distinct points take an injective path in the
original topology. Every open set of the coarsening is open in
that topology, so the same path remains continuous. $\blacksquare$
