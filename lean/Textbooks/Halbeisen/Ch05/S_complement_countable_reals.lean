/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.complement_countable_reals: complements of countable sets of reals

The item states, as an exercise left to the reader, that removing a countable set of reals from the reals leaves a
set of the same cardinality as the reals. The Lean statement takes "countable" in the book's sense, finite or
countably infinite, as `Set.Countable`, and writes the complement as `Set.univ \ A`. Both cardinalities are
`Cardinal.mk` values in universe `0`. The proof splits the reals into the complement and the countable set, notes
that the complement is uncountable and so infinite, and uses that an infinite cardinal absorbs a countable one.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.S.complement_countable_reals. For every countable set `A` of reals, the set of reals not in `A`
has the same cardinality as the set of all reals. -/
theorem complement_countable_reals_mk_eq (A : Set ℝ) (hA : A.Countable) :
    Cardinal.mk ↥(Set.univ \ A) = Cardinal.mk ℝ := by
  -- The reals split into the complement of `A` and `A` itself, so their cardinalities add up.
  have hsplit : Cardinal.mk ↥(univ \ A) + Cardinal.mk ↥A = Cardinal.mk ↥(univ : Set ℝ) :=
    Cardinal.mk_sdiff_add_mk (subset_univ A)
  rw [Cardinal.mk_univ] at hsplit
  -- A countable set has cardinality at most aleph_0.
  have hAle : Cardinal.mk ↥A ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.mpr hA
  -- The complement is uncountable: otherwise the reals would be a union of two countable sets.
  have hB : Cardinal.aleph0 ≤ Cardinal.mk ↥(univ \ A) := by
    by_contra h
    have hBc : (univ \ A).Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (le_of_lt (not_le.mp h))
    have hcover : (univ : Set ℝ) ⊆ (univ \ A) ∪ A := by
      intro x _
      by_cases hx : x ∈ A
      · exact Or.inr hx
      · exact Or.inl ⟨trivial, hx⟩
    exact Cardinal.not_countable_real ((hBc.union hA).mono hcover)
  -- An infinite cardinal absorbs a countable one.
  have habsorb : Cardinal.mk ↥(univ \ A) + Cardinal.mk ↥A = Cardinal.mk ↥(univ \ A) :=
    Cardinal.add_eq_left hB (hAle.trans hB)
  rw [← hsplit, habsorb]

end Halbeisen
