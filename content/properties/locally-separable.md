---
name: "Locally separable"
role: secondary
counted: false
lean: TopologyByExample.LocallySeparableSpace X
lean_invariant: TopologyByExample.LocallySeparableSpace.invariant
forms:
  adjective: "locally separable"
  predicate: "is locally separable"
  negation: "is not locally separable"
  plural: "are locally separable"
  plural_negation: "are not locally separable"
---
## Definition

A space is **locally separable** if each point has a
[separable](separable.md) neighbourhood with its subspace topology.

## Motivation

To obtain a dense set it suffices to choose separable neighbourhoods
whose union is dense and take a dense subset of each. Thus
[a weakly Lindelöf locally separable space is separable](../theorems/locally-separable-weakly-lindelof-implies-separable.md).
Local separability itself passes to [open subspaces](../theorems/open-subspace-locally-separable.md).
