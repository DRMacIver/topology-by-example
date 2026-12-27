/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockBound
public import Mathlib.Analysis.Convex.PartitionOfUnity
public import Mathlib.Topology.Semicontinuity.Basic
import Mathlib.Algebra.Order.Group.Indicator
import Mathlib.Topology.Algebra.Indicator

/-!
# Continuous majorants on finite blocks

A nonnegative family of upper semicontinuous functions with sum at
most one has continuous majorants on each finite block with sum at
most two. One may preserve vanishing off a prescribed clopen set in
each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {I K : Type*} [TopologicalSpace K] [NormalSpace K] [ParacompactSpace K]

/-- On a finite set of indices, continuously majorize upper
semicontinuous functions while keeping control of the sum. -/
theorem exists_continuous_majorant_sum {φ : I → K → ℝ}
    (hφ : ∀ j, UpperSemicontinuous (φ j)) (hn : ∀ j t, 0 ≤ φ j t)
    (F : Finset I) (hs : ∀ t, ∑ j ∈ F, φ j t ≤ 1) :
    ∃ g : C(K, I → ℝ), ∀ t, (∀ j, 0 ≤ g t j) ∧
      (∀ j ∈ F, φ j t ≤ g t j) ∧ ∑ j ∈ F, g t j ≤ 2 := by
  let V (t : K) : Set (I → ℝ) := {u | (∀ j, 0 ≤ u j) ∧
    (∀ j ∈ F, φ j t ≤ u j) ∧ ∑ j ∈ F, u j ≤ 2}
  refine exists_continuous_forall_mem_convex_of_local_const (t := V) ?_ ?_
  · rintro t u ⟨hu, hfu, hsu⟩ v ⟨hv, hfv, hsv⟩ a b ha hb hab
    refine ⟨fun j ↦ add_nonneg (mul_nonneg ha (hu j)) (mul_nonneg hb (hv j)),
      fun j hj ↦ ?_, ?_⟩
    · change _ ≤ a * u j + b * v j
      calc
        φ j t = a * φ j t + b * φ j t := by rw [← add_mul, hab, one_mul]
        _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left (hfu j hj) ha)
          (mul_le_mul_of_nonneg_left (hfv j hj) hb)
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
        ← Finset.mul_sum]
      exact (add_le_add (mul_le_mul_of_nonneg_left hsu ha)
        (mul_le_mul_of_nonneg_left hsv hb)).trans_eq (by rw [← add_mul, hab, one_mul])
  · intro t
    let δ : ℝ := 1 / ((F.card : ℝ) + 1)
    have hp : 0 < δ := by unfold δ; positivity
    have hl : (F.card : ℝ) * δ ≤ 1 := by
      unfold δ
      rw [mul_one_div, div_le_iff₀ (by positivity)]
      linarith
    refine ⟨fun j ↦ φ j t + δ, ?_⟩
    have hev : ∀ᶠ z in 𝓝 t, ∀ j ∈ F, φ j z < φ j t + δ :=
      (eventually_all_finset F).mpr fun j _ ↦ hφ j t _ (lt_add_of_pos_right _ hp)
    filter_upwards [hev] with z hz
    refine ⟨fun j ↦ add_nonneg (hn j t) hp.le, fun j hj ↦ (hz j hj).le, ?_⟩
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
    linarith [hs t]

namespace Hyperplane

/-- Form continuous block weights preserving the zero coordinates
outside each given clopen set. -/
theorem exists_bounds {φ : ℕ → K → ℝ}
    (hφ : ∀ j, UpperSemicontinuous (φ j)) (hn : ∀ j t, 0 ≤ φ j t)
    (hs : ∀ F : Finset ℕ, ∀ t, ∑ j ∈ F, φ j t ≤ 1)
    {U : ℕ → Set K} (ho : ∀ j, IsClopen (U j))
    (hz : ∀ j t, t ∉ U j → φ j t = 0) :
    ∃ w : Bounds K, (∀ F j, j ∈ F → ∀ t, φ j t ≤ w.weight F j t) ∧
      (∀ F j t, t ∉ U j → w.weight F j t = 0) := by
  classical
  choose g hg using fun F ↦ exists_continuous_majorant_sum hφ hn F (hs F)
  let f (F : Finset ℕ) (j : ℕ) := (U j).indicator (fun t ↦ g F t j)
  have h0 (F j t) : 0 ≤ f F j t := indicator_nonneg (fun _ _ ↦ (hg F _).1 j) _
  have hl (F t) : ∑ j ∈ F, f F j t ≤ 2 := by
    refine le_trans (Finset.sum_le_sum ?_) (hg F t).2.2
    intro j _
    by_cases h : t ∈ U j
    · exact (indicator_of_mem h _).le
    · rw [show f F j t = 0 from indicator_of_notMem h _]
      exact (hg F t).1 j
  refine ⟨⟨f, fun F j ↦ (ho j).continuous_indicator
    ((continuous_apply j).comp (g F).continuous), h0, hl⟩, ?_, ?_⟩
  · intro F j hj t
    change _ ≤ f F j t
    by_cases h : t ∈ U j
    · rw [show f F j t = _ from indicator_of_mem h (fun t ↦ g F t j)]
      exact (hg F t).2.1 j hj
    · rw [hz _ _ h]
      exact h0 _ _ _
  · exact fun F j _ h ↦ indicator_of_notMem h (fun t ↦ g F t j)

end Hyperplane

end TopologyByExample.Banach
