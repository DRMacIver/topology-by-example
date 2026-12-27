/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EdgeMass
import Mathlib.Tactic.Linarith

/-!
# Removing the mass outside a largest edge

Subtract the same amount from each positive weight, with
a floor at zero, and normalize. Until the amount reaches the
residual mass, the support can only shrink. On reaching it
only two coordinates can remain positive.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type*} [Fintype P] {s : Finset P} {x : Weights P}

/-- Remove at most one sixth from each weight. -/
def trim (x : Weights P) (t : I) : Weights P :=
  fun i ↦ max 0 (x i - min (residual x) ((t : ℝ) / 6))

/-- Normalize a nonzero collection of trimmed weights. -/
def shrink (x : Weights P) (t : I) : Weights P :=
  fun i ↦ trim x t i / ∑ j, trim x t j

theorem trim_nonneg (x : Weights P) (t : I) (i : P) : 0 ≤ trim x t i :=
  le_max_left _ _

theorem trim_sum_pos (hx : x ∈ Skel 3 s) (t : I) : 0 < ∑ j, trim x t j := by
  obtain ⟨i, hi⟩ := large_weight hx
  refine Finset.sum_pos' (fun j _ ↦ trim_nonneg _ _ j) ⟨i, Finset.mem_univ _, ?_⟩
  exact lt_of_lt_of_le (sub_pos.mpr ((min_le_right _ _).trans_lt
    (show (t : ℝ) / 6 < x i by linarith [t.property.2]))) (le_max_right _ _)

theorem shrink_on (hx : x ∈ Skel 3 s) (t : I) {u : Finset P}
    (hu : ∀ i ∉ u, trim x t i = 0) : On u (shrink x t) := by
  have h := trim_sum_pos hx t
  refine ⟨fun i ↦ div_nonneg (trim_nonneg _ _ i) h.le, ?_, ?_⟩
  · unfold shrink
    rw [← Finset.sum_div, div_self h.ne']
  · intro i hi
    by_contra hn
    exact hi (by rw [shrink, hu i hn, zero_div])

theorem trim_zero (hx : On s x) (t : I) {i : P} (hi : i ∉ s) : trim x t i = 0 := by
  rw [trim, hx.zero hi, max_eq_left]
  exact sub_nonpos.mpr (le_min (residual_nonneg hx) (div_nonneg t.property.1 (by norm_num)))

theorem shrink_mem (hx : x ∈ Skel 3 s) (t : I) : shrink x t ∈ Skel 3 s := by
  obtain ⟨u, hu, hc, h⟩ := hx
  exact ⟨u, hu, hc, shrink_on ⟨u, hu, hc, h⟩ t fun _ hi ↦ trim_zero h t hi⟩

theorem shrink_edge (hx : x ∈ Skel 3 s) (t : I) (ht : residual x ≤ (t : ℝ) / 6) :
    shrink x t ∈ Skel 2 s := by
  classical
  obtain ⟨u, hu, h⟩ := residual_bounds (Skel.on hx)
  refine ⟨u ∩ s, Finset.inter_subset_right,
    (Finset.card_le_card Finset.inter_subset_left).trans hu, shrink_on hx t ?_⟩
  intro i hi
  by_cases hm : i ∈ s
  · have hn : i ∉ u := fun he ↦ hi (Finset.mem_inter.mpr ⟨he, hm⟩)
    rw [trim, min_eq_left ht, max_eq_left (sub_nonpos.mpr (h i hn))]
  · exact trim_zero (Skel.on hx) t hm

theorem shrink_zero (hx : On s x) : shrink x 0 = x := by
  have he : trim x 0 = x := by
    funext i
    simp [trim, min_eq_right (residual_nonneg hx), max_eq_right (hx.nonneg i)]
  funext i
  rw [shrink, he, hx.mass, div_one]

end Weights

end TopologyByExample.CellLike
