---
name: The one-point compactification of an almost discrete space is nodec
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.almost-discrete, result.nodec]
status: lean
lean: TopologyByExample.NodecSpace.onePoint_of_almostDiscrete
lean_proof: fun h ↦ @TopologyByExample.NodecSpace.onePoint_of_almostDiscrete _ _ h
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of an [almost discrete space](../properties/almost-discrete.md) is
[nodec](../properties/nodec.md).

## Proof

A nowhere dense set in the original space cannot contain an isolated
point. Thus it is empty or consists of the unique nonisolated point,
which is closed since all other points are isolated. Apply the
[criterion for one-point compactifications](one-point-compactification-nodec-criterion.md).
$\blacksquare$
