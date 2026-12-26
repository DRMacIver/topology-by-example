---
name: A compact set of countable character in the closed extension
kind: transfer
operator: closed-extension
clauses:
  - [result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.ClosedExtension.compactCountableCharacter
---
## Statement

The [closed extension](../operators/closed-extension.md) of any space
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

The added set is a single isolated point. An added singleton is nonempty, compact and open.
A compact open set is its own smallest open neighbourhood. $\blacksquare$
