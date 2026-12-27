---
name: A nonempty compact set of countable character supplies a point
kind: implication
hypotheses: [has-compact-set-of-countable-character]
conclusion: ~empty-space-property
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.nonempty
lean_proof: fun he ↦ he.false (TopologyByExample.HasCompactSetOfCountableCharacter.nonempty h1).some
---
## Statement

A space with a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
is [nonempty](../properties/empty-space-property.md).

## Proof

Any point of the compact set is a point of the space. $\blacksquare$
