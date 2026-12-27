---
name: A compact set of countable character in the cofinite layer extension
kind: transfer
operator: cofinite-layer
clauses:
  - [result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.CofiniteLayer.compactCountableCharacter
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of any space
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

The added set is an open set with the cofinite topology. It is nonempty, compact and open.
A compact open set is its own smallest open neighbourhood. $\blacksquare$
