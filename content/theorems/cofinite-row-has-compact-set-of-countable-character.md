---
name: A compact set of countable character in the cofinite row extension
kind: transfer
operator: cofinite-row
clauses:
  - [result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.CofiniteRow.compactCountableCharacter
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of any space
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

The added set is a row consisting of isolated points. An added singleton is nonempty, compact and open.
A compact open set is its own smallest open neighbourhood. $\blacksquare$
