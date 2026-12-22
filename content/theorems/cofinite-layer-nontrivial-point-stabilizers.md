---
name: 'Nontrivial point stabilizers in a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.CofiniteLayer.nontrivial_stabilizers
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Given any point, transpose two added points distinct from it and fix
everything else. This [continuous](cofinite-layer-maps.md) involution
is a nonidentity homeomorphism fixing the given point. $\blacksquare$
