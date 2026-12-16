---
name: 'Initial ordinal of $(2^{\mathfrak c})^+$'
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.InitialOrdinal.successor_nonempty
lean:
  type: TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle08
forms:
  subject: the initial ordinal of $(2^{\mathfrak c})^+$
---
## Definition

Let $\kappa=(2^{\mathfrak c})^+$, the cardinal successor of $2^{\mathfrak c}$.
Take the least ordinal of cardinality $\kappa$, viewed as the set of all
smaller ordinals, with its order topology.

## Description

This [ordinal space](ordinal-space.md) has [cardinality $\kappa$](cardinality-at-most-2-to-c.md).
Each successor ordinal is isolated, so a dense set must contain all of them.
In particular, its [density exceeds the continuum](../../theorems/ordinal-space-density-at-most-c-implies-cardinality-at-most-c.md).
