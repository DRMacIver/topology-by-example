/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Independent

/-!
# Bounding the number of missed events

A set of mass at least p that misses m independent events of mass p,
up to null intersections, has mass at most (1 − p)ᵐ. Bernoulli's
inequality then gives m ≤ 1 / p².

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open MeasureTheory Set

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation.Random

private theorem bernoulli_bound {n m : ℕ}
    (h : (2⁻¹ : ℝ) ^ n ≤ (1 - (2⁻¹ : ℝ) ^ n) ^ m) : m ≤ 4 ^ n := by
  let p := (2⁻¹ : ℝ) ^ n
  have hp : 0 ≤ p := by unfold p; positivity
  have hu : p ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hm : (m : ℝ) * p ≤ (1 + p) ^ m :=
    (le_add_of_nonneg_left zero_le_one).trans (one_add_mul_le_pow (by linarith) _)
  have h' : (m : ℝ) * (4 ^ n)⁻¹ ≤ 1 := by
    calc
      _ = p * (m * p) := by
        have h4 : (4 ^ n : ℝ)⁻¹ = p * p := by
          unfold p
          rw [← mul_pow, ← inv_pow]
          norm_num
        rw [h4]
        ring
      _ ≤ (1 - p) ^ m * (1 + p) ^ m := mul_le_mul h hm (by positivity)
          (pow_nonneg (sub_nonneg.mpr hu) _)
      _ ≤ 1 := by
        rw [← mul_pow]
        exact pow_le_one₀ (mul_nonneg (sub_nonneg.mpr hu) (by positivity)) (by nlinarith)
  rw [← div_eq_mul_inv, div_le_iff₀ (by positivity), one_mul] at h'
  exact_mod_cast h'

private theorem finite_miss_bound (n : ℕ) (W : Set Bits) (s : Finset ℕ)
    (hs : ∀ j ∈ s, (2⁻¹ : ℝ) ^ n ≤ μ.real W ∧ μ.real (W ∩ event n j) = 0) :
    s.card ≤ 4 ^ n := by
  rcases s.eq_empty_or_nonempty with h | ⟨j, hj⟩
  · simp [h]
  have hsub : W ⊆ (⋂ j ∈ s, (event n j)ᶜ) ∪ ⋃ j ∈ s, W ∩ event n j := by
    intro w hw
    by_cases hm : ∃ j ∈ s, w ∈ event n j
    · obtain ⟨j, hj, hwj⟩ := hm
      exact Or.inr (mem_iUnion₂.mpr ⟨j, hj, hw, hwj⟩)
    · exact Or.inl (mem_iInter₂.mpr fun j hj hwj ↦ hm ⟨j, hj, hwj⟩)
  refine bernoulli_bound ((hs j hj).1.trans ((measureReal_mono hsub).trans
    ((measureReal_union_le _ _).trans ?_)))
  refine (add_le_add le_rfl (measureReal_biUnion_finset_le _ _)).trans ?_
  rw [miss_measure, Finset.sum_eq_zero fun j hj ↦ (hs j hj).2, add_zero]

theorem misses_finite (n : ℕ) (W : Set Bits) :
    {j | (2⁻¹ : ℝ) ^ n ≤ μ.real W ∧ μ.real (W ∩ event n j) = 0}.Finite := by
  by_contra h
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq h (4 ^ n + 1)
  have := finite_miss_bound n W s (fun _ hj ↦ hs hj)
  omega

/-- All columns missed up to null sets, counted only for W of sufficient mass. -/
def misses (n : ℕ) (W : Set Bits) : Finset ℕ := (misses_finite n W).toFinset

theorem mem_misses {n j : ℕ} {W : Set Bits} :
    j ∈ misses n W ↔ (2⁻¹ : ℝ) ^ n ≤ μ.real W ∧ μ.real (W ∩ event n j) = 0 :=
  Set.Finite.mem_toFinset _

theorem card_misses (n : ℕ) (W : Set Bits) : (misses n W).card ≤ 4 ^ n :=
  finite_miss_bound n W _ (fun _ hj ↦ mem_misses.mp hj)

end TopologyByExample.Forcing.Cichon.Localization
