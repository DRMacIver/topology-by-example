---
name: 'Spaces with a generic point are compact-bounded'
kind: implication
hypotheses: [has-generic-point]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.HasGenericPoint.compactBounded
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md) is
[compact-bounded](../properties/compact-bounded.md).

## Proof

The singleton consisting of a generic point is compact and meets every
nonempty open set. $\blacksquare$
