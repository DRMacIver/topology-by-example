/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibresCardinals

/-!
# Toronto chains strictly between the continuum and its power set

Under CH, the first allowable cardinal of countable cofinality is
aleph omega. If it is at most the size of the power set of the continuum,
König's theorem makes the inequality strict. This gives both possible
Lindelöf signs under a single pair of cardinal assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Ordinal

namespace TopologyByExample.LowerOrdinal

universe u

/-- Both Lindelöf alternatives for Toronto chains of size strictly between
the continuum and the cardinality of its power set. -/
theorem power_interval_models (hc : (𝔠 : Cardinal.{u}) = ℵ₁)
    (hp : (ℵ_ ω : Cardinal.{u}) ≤ 2 ^ 𝔠) (L : Prop) :
    ∃ κ : Cardinal.{u}, 𝔠 < κ ∧ κ < 2 ^ 𝔠 ∧ TorontoCardinal κ L := by
  have hω : (ℵ_ ω : Cardinal.{u}) < 2 ^ 𝔠 := by
    refine hp.lt_of_ne fun h ↦ ?_
    have hcof : ℵ₀ < ((2 : Cardinal.{u}) ^ 𝔠).ord.cof :=
      aleph0_le_continuum.trans_lt (lt_cof_ord_power aleph0_le_continuum Cardinal.one_lt_two)
    rw [← h] at hcof
    simp at hcof
  have ht := toronto_intervals.{u} 1 (2 ^ 𝔠)
  rw [one_add_omega0, show (1 + 1 : Ordinal.{u}) = 2 by norm_num] at ht
  by_cases h : L
  · rw [show L = True from propext (iff_true_intro h)]
    obtain ⟨κ, hk, hκ⟩ := ht.2.mpr hω
    exact ⟨κ, hc.trans_lt hk, hκ⟩
  rw [show L = False from propext (iff_false_intro h)]
  have h₂ : (2 : Ordinal.{u}) < ω := by simp
  have he := ht.1.mpr ((aleph_lt_aleph.mpr h₂).trans hω)
  obtain ⟨κ, hk, hκ⟩ := he
  exact ⟨κ, hc.trans_lt hk, hκ⟩

end TopologyByExample.LowerOrdinal
