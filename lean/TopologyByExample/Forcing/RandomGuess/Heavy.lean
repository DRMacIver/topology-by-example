/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Weight
import TopologyByExample.Forcing.RandomGuess.Nonmeagre

/-!
# Strings with many light sets below them

Let a light set of strings `g v` be given for each string `v` of length `L`. By Fubini's theorem
only a small part of the strings `σ` of length `K` have the property that, for a large part of the
strings `v`, some member of `g v` is an initial segment of `σ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.RandomGuess

open PartitionTight
open scoped ENNReal

/-- The strings of length `K` above one string. -/
private theorem weight_above_le (K : ℕ) (t : Str) :
    weight {s | s.length = K ∧ t <+: s} ≤ 2⁻¹ ^ t.length := by
  have h : {s | s.length = K ∧ t <+: s} ⊆ (fun u : Str ↦ t ++ u) ''
      {u | u.length = K - t.length} := by
    rintro _ ⟨hl, u, rfl⟩
    exact ⟨u, by simp only [Set.mem_ofPred_eq, List.length_append] at hl ⊢; omega, rfl⟩
  refine (weight_mono h).trans_eq ?_
  rw [weight_image (fun _ _ h ↦ by simpa using h) (k := t.length)
    (fun s ↦ by simp [Nat.add_comm]), weight_level, one_mul]

/-- The strings of length `K` above some member of a set. -/
private theorem weight_cone_le (K : ℕ) (A : Set Str) :
    weight {s | s.length = K ∧ ∃ t ∈ A, t <+: s} ≤ weight A := by
  have h : {s | s.length = K ∧ ∃ t ∈ A, t <+: s} ⊆
      ⋃ t, {s | t ∈ A ∧ s.length = K ∧ t <+: s} := by
    rintro s ⟨hl, t, ht, hs⟩
    exact Set.mem_iUnion.mpr ⟨t, ht, hl, hs⟩
  refine (weight_mono h).trans ((weight_iUnion_le _).trans ?_)
  conv_rhs => unfold weight
  refine tsum_le_tsum fun t ↦ ?_
  by_cases ht : t ∈ A
  · rw [Set.indicator_of_mem ht]
    refine (weight_mono ?_).trans (weight_above_le K t)
    rintro s ⟨-, hs⟩
    exact hs
  · have : {s | t ∈ A ∧ s.length = K ∧ t <+: s} = ∅ :=
      Set.eq_empty_of_forall_notMem fun s hs ↦ ht hs.1
    simp [this, weight]

/-- **Few strings lie above members of many light sets.** -/
theorem weight_heavy_le {L K i : ℕ} (g : Str → Set Str)
    (hg : ∀ v, weight (g v) ≤ 2⁻¹ ^ (2 * i)) :
    weight {σ | σ.length = K ∧ 2⁻¹ ^ i < weight {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ}} ≤
      2⁻¹ ^ i := by
  classical
  set H : Set Str := {σ | σ.length = K ∧
    2⁻¹ ^ i < weight {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ}} with hH
  let F (σ v : Str) : ℝ≥0∞ := if v.length = L ∧ σ.length = K ∧ ∃ t ∈ g v, t <+: σ then
    2⁻¹ ^ v.length * 2⁻¹ ^ σ.length else 0
  have h1 : 2⁻¹ ^ i * weight H ≤ ∑' σ, ∑' v, F σ v := by
    conv_lhs => unfold weight
    rw [← ENNReal.tsum_mul_left]
    refine tsum_le_tsum fun σ ↦ ?_
    by_cases hσ : σ ∈ H
    · rw [Set.indicator_of_mem hσ]
      refine (mul_le_mul_left hσ.2.le _).trans_eq ?_
      unfold weight
      rw [← ENNReal.tsum_mul_right]
      refine tsum_congr fun v ↦ ?_
      by_cases hv : v.length = L ∧ ∃ t ∈ g v, t <+: σ
      · rw [Set.indicator_of_mem (show v ∈ {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ} from hv)]
        exact (ite_eq_left ⟨hv.1, hσ.1, hv.2⟩).symm
      · rw [Set.indicator_of_notMem (show v ∉ {v | v.length = L ∧ ∃ t ∈ g v, t <+: σ} from hv),
          zero_mul]
        exact (ite_eq_right fun h ↦ hv ⟨h.1, h.2.2⟩).symm
    · rw [Set.indicator_of_notMem hσ, mul_zero]
      exact zero_le
  have h2 : ∑' σ, ∑' v, F σ v ≤ 2⁻¹ ^ (2 * i) := by
    rw [tsum_comm]
    calc ∑' v, ∑' σ, F σ v
        ≤ ∑' v, {v : Str | v.length = L}.indicator (fun v ↦ 2⁻¹ ^ v.length) v * 2⁻¹ ^ (2 * i) := by
          refine tsum_le_tsum fun v ↦ ?_
          by_cases hv : v.length = L
          · rw [Set.indicator_of_mem (show v ∈ {v : Str | v.length = L} from hv)]
            refine le_trans (le_of_eq ?_)
              (mul_le_mul_right ((weight_cone_le K (g v)).trans (hg v)) _)
            unfold weight
            rw [← ENNReal.tsum_mul_left]
            refine tsum_congr fun σ ↦ ?_
            by_cases hσ : σ.length = K ∧ ∃ t ∈ g v, t <+: σ
            · rw [Set.indicator_of_mem (show σ ∈ {σ | σ.length = K ∧ ∃ t ∈ g v, t <+: σ} from hσ)]
              exact ite_eq_left ⟨hv, hσ⟩
            · rw [Set.indicator_of_notMem
                (show σ ∉ {σ | σ.length = K ∧ ∃ t ∈ g v, t <+: σ} from hσ), mul_zero]
              exact ite_eq_right fun h ↦ hσ h.2
          · have : ∀ σ, F σ v = 0 := fun σ ↦ ite_eq_right fun h ↦ hv h.1
            simp [this]
      _ = 2⁻¹ ^ (2 * i) := by
          rw [ENNReal.tsum_mul_right]
          exact (congrArg (· * _) (weight_level L)).trans (one_mul _)
  have h3 : (2⁻¹ : ℝ≥0∞) ^ i ≠ 0 := pow_ne_zero _ (by simp)
  have h4 : (2⁻¹ : ℝ≥0∞) ^ i ≠ ∞ := ENNReal.pow_ne_top (by simp)
  have h5 : 2⁻¹ ^ i * weight H ≤ 2⁻¹ ^ i * 2⁻¹ ^ i := by
    rw [← pow_add, ← two_mul]
    exact h1.trans h2
  exact (ENNReal.mul_le_mul_iff_right h3 h4).mp h5

end TopologyByExample.Forcing.RandomGuess
