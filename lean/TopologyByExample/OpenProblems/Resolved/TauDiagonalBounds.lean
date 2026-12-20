/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Bounding the τ-diagonalization number

A family of cofinite sets indexed by all sequences suffices to defeat every
diagonal. Combine this with the Baire category theorem under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
public section

open Cardinal Set TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.TauDiagonalBounds

/-- A countable family of meagre sets cannot cover the real line. -/
theorem alephOne_le_covMeagre : ℵ₁ ≤ covMeagre := by
  unfold covMeagre
  refine le_csInf ?_ ?_
  · refine ⟨_, range (fun x : ℝ => ({x} : Set ℝ)), ?_, by ext; simp, rfl⟩
    rintro _ ⟨x, rfl⟩
    apply IsNowhereDense.isMeagre
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
  · rintro _ ⟨F, hm, hu, rfl⟩
    by_contra! h
    have : Countable F := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    apply not_isMeagre_of_isOpen (isOpen_univ (X := ℝ)) univ_nonempty
    rw [← hu, sUnion_eq_iUnion]
    exact isMeagre_iUnion fun M => hm M.val M.property

/-- TBE-OP-4749. CH rules out a strict inequality. -/
theorem noGap (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SelectionAndReals.CovMeagreLessThanTauDiagonalizationNumber := by
  let A (g : ℕ → ℕ) (n : ℕ) := (univ : Set ℕ) \ {g n}
  have hu : #(range A) ≤ 𝔠 := by
    apply mk_range_le.trans
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  apply not_lt_of_ge
  refine (csInf_le' ?_).trans (hu.trans (h.le.trans alephOne_le_covMeagre))
  refine ⟨range A, ⟨?_, ?_⟩, ?_, rfl⟩
  · rintro _ ⟨g, rfl⟩ n
    exact infinite_univ.sdiff (finite_singleton (g n))
  · rintro n _ ⟨f, rfl⟩ _ ⟨g, rfl⟩
    left
    apply (finite_singleton (g n)).subset
    exact fun x hx => by_contra fun hne => hx.2 ⟨mem_univ _, hne⟩
  · rintro ⟨g, hg⟩
    obtain ⟨n, hn⟩ := hg (A g) (mem_range_self _)
    exact hn.2 rfl

end TopologyByExample.OpenProblems.Resolved.TauDiagonalBounds
