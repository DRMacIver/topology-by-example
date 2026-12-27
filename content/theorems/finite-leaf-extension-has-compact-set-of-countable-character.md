---
name: Nonempty compact sets of countable character in the private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.has-compact-set-of-countable-character, ~arg1.empty-space-property]
  - [arg1.empty-space-property, result.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.FiniteLeafExtension.compactCountableCharacter_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.compactCountableCharacter_iff.mp,
   or_iff_not_imp_left.mpr TopologyByExample.FiniteLeafExtension.compactCountableCharacter_iff.mpr⟩
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if $X$ is [nonempty](../properties/empty-space-property.md).

## Proof

*From the base to the extension.* Choose a point of $X$.
A leaf over this point
is isolated, so its singleton is compact and open and has countable
character.

*From the extension to the base.* Any point in the nonempty compact set
projects to a point of $X$. $\blacksquare$
