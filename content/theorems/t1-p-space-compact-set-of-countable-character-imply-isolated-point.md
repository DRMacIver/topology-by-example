---
name: 'An isolated point from a compact set of countable character'
kind: implication
hypotheses: [t1, p-space, has-compact-set-of-countable-character]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.isolated
---
## Statement

A [T₁](../properties/t1.md) [P-space](../properties/p-space.md) with a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

There is a [nonempty compact open set](p-space-compact-set-of-countable-character.md).
This set is itself a [P-space](p-space-subspace.md), hence is
[finite](p-space-countably-compact-finite.md) since it is compact and T₁.
Deleting all but one of its points leaves an open singleton. $\blacksquare$
