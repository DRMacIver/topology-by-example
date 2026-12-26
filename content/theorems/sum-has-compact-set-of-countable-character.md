---
name: Nonempty compact sets of countable character in sums
kind: transfer
operator: sum
clauses:
  - [~arg1.has-compact-set-of-countable-character, result.has-compact-set-of-countable-character]
  - [~arg2.has-compact-set-of-countable-character, result.has-compact-set-of-countable-character]
  - [~result.has-compact-set-of-countable-character, arg1.has-compact-set-of-countable-character, arg2.has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.sum_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.HasCompactSetOfCountableCharacter.sum_iff.mpr (.inl h),
   fun h ↦ TopologyByExample.HasCompactSetOfCountableCharacter.sum_iff.mpr (.inr h),
   TopologyByExample.HasCompactSetOfCountableCharacter.sum_iff.mp⟩
---
## Statement

The disjoint sum $X\sqcup Y$ has a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
if and only if at least one summand does.

## Proof

*From a summand to the sum.* A summand is open, so the
[open map theorem](has-compact-set-of-countable-character-open-images.md)
applies to its inclusion.

*From the sum to a summand.* A nonempty compact set $K$ of countable
character in the sum meets some summand. Its intersection with that
closed summand is compact. The traces of an outer base at $K$ form
an outer base at the intersection, since to an open neighbourhood in
the summand one may adjoin the other summand to cover $K$. $\blacksquare$
