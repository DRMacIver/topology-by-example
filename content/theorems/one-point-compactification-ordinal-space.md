---
name: One-point compactification preserves ordinal spaces
kind: transfer
operator: one-point-compactification
rule: all-implies
property: ordinal-space
status: lean
lean: TopologyByExample.OrdinalTopologySpace.onePoint
lean_proof: TopologyByExample.OrdinalTopologySpace.onePoint inferInstance
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of an [ordinal space](../properties/ordinal-space.md) is an ordinal space.

## Proof

By the [description for a well-order](one-point-compactification-well-order.md),
the compactification is obtained by adjoining a greatest element
and taking the order topology. The extended order is again a
well-order. $\blacksquare$
