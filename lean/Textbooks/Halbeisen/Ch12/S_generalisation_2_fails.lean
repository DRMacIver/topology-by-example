/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.generalisation_2_fails: a two-colouring of the two-block finite partitions

The item states that the finite-colour form of the dual Ramsey statement (Generalisation 2) fails, already
for two blocks. It exhibits a two-colouring of the finite partitions with two blocks, and asserts that for
every infinite partition `X` of `ω` the family `(X)^(2)` of two-block finite partitions coarser than `X`
contains both colours. The colouring is given explicitly in the book, so it is a named object here
(`dichromaticColouring`), and the existence statement is derived from the claim about it.

The two-block finite partitions are `omegaFiniteNBlocks 2` and the family `(X)^(2)` is
`xFiniteNBlocks X 2`. The colouring is a total function on `Set (Set ℕ)`, and only its values on
`omegaFiniteNBlocks 2` matter. The book labels the two blocks of a pair `{s₀, s₁}` and writes the
colour in terms of `s₀`. The formalisation reads `s₀` as the block containing `0`, which is the only
reading under which the value does not depend on how the pair is labelled. Blocks of a finite partition
are nonempty and finite, so `sSup` on `ℕ` is their maximum. The notion "dichromatic" has no glossary
entry and is unfolded in the local definition `IsDichromatic` as "both colours occur".

The book leaves the dichromatic claim to the reader; it is stated here with proof left to be supplied.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
open Classical in
/-- Halbeisen 12.S.generalisation_2_fails (local notion). The two-colouring of the finite partitions with two
blocks used in the item. A partition `S` gets colour `0` when the block containing `0` has a smaller maximum
than the other block, and colour `1` otherwise. -/
noncomputable def dichromaticColouring (S : Set (Set ℕ)) : Fin 2 :=
  if ∃ s₀ ∈ S, 0 ∈ s₀ ∧ ∀ s₁ ∈ S, s₁ ≠ s₀ → sSup s₀ < sSup s₁ then 0 else 1

-- LOCAL DEF
/-- Halbeisen 12.S.generalisation_2_fails (local notion). A colouring of a family is dichromatic on a
subfamily when the subfamily contains members of both colours. -/
def IsDichromatic {α : Type u} (π : α → Fin 2) (A : Set α) : Prop :=
  (∃ a ∈ A, π a = 0) ∧ (∃ a ∈ A, π a = 1)

/-- Halbeisen 12.S.generalisation_2_fails. For every infinite partition `X` of `ω`, the two-block finite
partitions coarser than `X` realise both colours under the colouring `dichromaticColouring`. -/
theorem dichromatic_xFiniteNBlocks_two (X : Set (Set ℕ)) (hX : X ∈ omegaInfPartitions) :
    IsDichromatic dichromaticColouring (xFiniteNBlocks X 2) := by
  sorry

/-- Halbeisen 12.S.generalisation_2_fails (existential form). There is a two-colouring of the finite
partitions with two blocks such that, for every infinite partition `X` of `ω`, the family `(X)^(2)` realises
both colours. -/
theorem exists_dichromatic_colouring_xFiniteNBlocks_two :
    ∃ π : Set (Set ℕ) → Fin 2, ∀ X ∈ omegaInfPartitions, IsDichromatic π (xFiniteNBlocks X 2) :=
  ⟨dichromaticColouring, dichromatic_xFiniteNBlocks_two⟩

end Halbeisen
