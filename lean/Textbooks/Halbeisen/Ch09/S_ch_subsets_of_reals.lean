/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.ch_subsets_of_reals: subsets of the reals under the Continuum Hypothesis

The item is a remark in the opening section of Chapter 9, on the cardinals `ω₁` and `𝔠`. It says that the
Continuum Hypothesis is equivalent to the statement that every set of reals is either countable or
equinumerous with the reals. The statement is formalized as one equivalence: `CH` (Basic's `ℵ₁ = 𝔠`) holds
exactly when every subset `A` of `ℝ` satisfies that `A` is countable (`Set.Countable`, that is finite or
countably infinite, as the book uses the word) or `Cardinal.mk A = Cardinal.mk ℝ`. No hypothesis is added and no
degenerate case arises. The statement is about all subsets of `ℝ`, not only Borel sets.

The item has no deferred parts. The book omits the proof as obvious; here the equivalence is proved from
Mathlib's cardinal arithmetic. The forward direction uses that a set of reals is either countable or
strictly above `ℵ₀`, and so at least `ℵ₁`, and that `ℵ₁` is the continuum under CH. The reverse direction
takes a set of reals of size `ℵ₁`, which exists whenever `ℵ₁ ≤ 𝔠`, and shows that it cannot be countable and
cannot have size `𝔠` unless `ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.ch_subsets_of_reals. The Continuum Hypothesis holds exactly when every set of reals is
either countable or has the same cardinality as the reals. -/
theorem continuum_hypothesis_iff_subsets_of_reals :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.mk ℝ := by
  constructor
  · intro h A
    by_cases hA : A.Countable
    · exact Or.inl hA
    · right
      have hnc : Uncountable A := not_countable_iff.1 (fun c => hA (Set.countable_coe_iff.1 c))
      have hunc : Cardinal.aleph0 < Cardinal.mk A := Cardinal.aleph0_lt_mk_iff.2 hnc
      have hle : Cardinal.aleph 1 ≤ Cardinal.mk A := Cardinal.aleph_one_le_iff.2 hunc
      have hup : Cardinal.mk A ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_set_le A
      unfold CH at h
      rw [h] at hle
      rw [Cardinal.mk_real]
      exact le_antisymm hup hle
  · intro h
    unfold CH
    refine le_antisymm Cardinal.aleph_one_le_continuum ?_
    by_contra hlt
    rw [not_le] at hlt
    have hwit : Cardinal.aleph 1 ≤ Cardinal.mk (Set.univ : Set ℝ) := by
      rw [Cardinal.mk_univ, Cardinal.mk_real]
      exact Cardinal.aleph_one_le_continuum
    obtain ⟨p, -, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 hwit
    rcases h p with hc | hc
    · have h1 : Cardinal.mk p ≤ Cardinal.aleph0 := Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [hp] at h1
      exact absurd h1 (not_le.2 Cardinal.aleph0_lt_aleph_one)
    · rw [hp, Cardinal.mk_real] at hc
      exact hlt.ne hc

end Halbeisen
