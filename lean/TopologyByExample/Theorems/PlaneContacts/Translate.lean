/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
import TopologyByExample.Theorems.FixedPointCancellation.Perturb
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Translating a neighbourhood of a compact set

Use the distance from the compact set to taper a small translation.
The added vector field is a strict contraction and its support is
compactly contained in the prescribed open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [ProperSpace X]

/-- Any sufficiently small translation can be realized near a compact set with
compact support in a given open neighbourhood and no extra displacement. -/
theorem translate_compact {K O : Set X} (hk : IsCompact K) (ho : IsOpen O) (hu : K ⊆ O) :
    ∃ r > 0, ∀ v : X, ‖v‖ < r → ∃ g : X ≃ₜ X, Inside g O ∧
      (∀ y, dist (g y) y ≤ ‖v‖) ∧ ∀ x ∈ K, ∀ᶠ y in 𝓝 x, g y = y + v := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨1, one_pos, fun v _ ↦ ⟨_, Inside.refl _, fun y ↦ by simp, by simp⟩⟩
  obtain ⟨δ, hδ, hδ'⟩ := hk.exists_cthickening_subset_open ho hu
  let r := δ / 2
  have hr : 0 < r := half_pos hδ
  refine ⟨r, hr, fun v hv ↦ ?_⟩
  let s (x : X) := min r (max (δ - infDist x K) 0)
  have hs (x y : X) : |s x - s y| ≤ ‖x - y‖ := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)
    · rw [sub_self, abs_zero]
      exact norm_nonneg _
    · refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left, abs_sub_comm, ← dist_eq_norm, ← Real.dist_eq]
      simpa using (lipschitz_infDist_pt K).dist_le_mul x y
  obtain ⟨g, hg⟩ := perturb (fun x ↦ s x • (r⁻¹ • v))
    (norm_nonneg (r⁻¹ • v)) (by
      rw [norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hr, inv_mul_lt_iff₀ hr, mul_one]
      exact hv) (fun x y ↦ by
      rw [← sub_smul, norm_smul, Real.norm_eq_abs, mul_comm]
      exact mul_le_mul_of_nonneg_left (hs x y) (norm_nonneg _))
  refine ⟨g, ⟨_, hδ', hk.cthickening, fun x hx ↦ ?_⟩, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · have hd : δ ≤ infDist x K := le_of_not_gt fun h ↦ hx
      (thickening_subset_cthickening δ K ((mem_thickening_iff_infDist_lt hn).mpr h))
    have he : s x = 0 := by
      unfold s
      rw [max_eq_right (sub_nonpos.mpr hd), min_eq_right hr.le]
    rw [hg, he, zero_smul, add_zero]
  · have h₀ : 0 ≤ s y := le_min hr.le (le_max_right _ _)
    rw [hg, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg h₀]
    refine (mul_le_mul_of_nonneg_right (min_le_left _ _) (norm_nonneg _)).trans ?_
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le), ← mul_assoc,
      mul_inv_cancel₀ hr.ne', one_mul]
  filter_upwards [ball_mem_nhds x hr] with y hy
  have hd : infDist y K < r := (infDist_le_dist_of_mem hx).trans_lt hy
  have he : s y = r := min_eq_left (le_max_of_le_left (by unfold r at *; linarith))
  rw [hg, he, smul_inv_smul₀ hr.ne']

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
