---
name: Nonempty compact sets of countable character in the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.has-compact-set-of-countable-character, ~arg1.empty-space-property]
  - [arg1.empty-space-property, result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.compactCountableCharacter_iff
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.compactCountableCharacter_iff.mp,
   or_iff_not_imp_left.mpr TopologyByExample.AlexandroffDuplicate.compactCountableCharacter_iff.mpr⟩
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if $X$ is [nonempty](../properties/empty-space-property.md).

## Proof

*From the base to the extension.* Choose a point of $X$.
Its outer copy
is isolated, so its singleton is compact and open and has countable
character.

*From the extension to the base.* Any point in the nonempty compact set
projects to a point of $X$. $\blacksquare$
