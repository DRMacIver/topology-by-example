/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoTriangle
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Quotient coordinates on a triangle

Split the weight of two vertices into its total and the
fraction assigned to the second vertex. If the total is zero,
the choice of that fraction does not matter.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

theorem split_mass (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    ∃ t : I, (a + b) * (1 - t) = a ∧ (a + b) * t = b := by
  rcases eq_or_lt_of_le (add_nonneg ha hb) with h | h
  · refine ⟨0, ?_, ?_⟩ <;> rw [← h, zero_mul] <;> linarith
  let t : I := ⟨b / (a + b), div_nonneg hb h.le, (div_le_one h).mpr (le_add_of_nonneg_left ha)⟩
  have ht : (a + b) * t = b := mul_div_cancel₀ b h.ne'
  exact ⟨t, by rw [mul_sub, ht, mul_one]; linarith, ht⟩

theorem tri_surj (x : Geo 3) : ∃ s t, tri s t = x := by
  have he := x.sum_weight
  rw [Fin.sum_univ_three] at he
  obtain ⟨t, ha, hb⟩ := split_mass _ _ (x.weight_nonneg 1) (x.weight_nonneg 2)
  let s := σ (time x 0)
  have hs : (s : ℝ) = x.weight 1 + x.weight 2 := by
    change 1 - x.weight 0 = _
    linarith
  refine ⟨s, t, ext ?_⟩
  intro i
  fin_cases i
  · change 1 - (s : ℝ) = x.weight 0
    linarith
  · change (s : ℝ) * (1 - t) = x.weight 1
    rwa [hs]
  · change (s : ℝ) * t = x.weight 2
    rwa [hs]

theorem alt_surj (x : Geo 3) : ∃ s t, alt s t = x := by
  have he := x.sum_weight
  rw [Fin.sum_univ_three] at he
  obtain ⟨t, ha, hb⟩ := split_mass _ _ (x.weight_nonneg 0) (x.weight_nonneg 1)
  let s := time x 2
  have hs : 1 - (s : ℝ) = x.weight 0 + x.weight 1 := by
    change 1 - x.weight 2 = _
    linarith
  refine ⟨s, t, ext ?_⟩
  intro i
  fin_cases i
  · change (1 - (s : ℝ)) * (1 - t) = x.weight 0
    rwa [hs]
  · change (1 - (s : ℝ)) * t = x.weight 1
    rwa [hs]
  · rfl

theorem tri_fiber {s t s' t' : I} (h : tri s t = tri s' t') :
    s = s' ∧ (s = 0 ∨ t = t') := by
  have e : 1 - (s : ℝ) = 1 - (s' : ℝ) := congrArg (fun x ↦ x.weight 0) h
  have hs : s = s' := Subtype.ext (by linarith)
  subst s'
  have ht : (s : ℝ) * t = (s : ℝ) * t' := congrArg (fun x ↦ x.weight 2) h
  refine ⟨rfl, or_iff_not_imp_left.mpr ?_⟩
  intro h0
  exact Subtype.ext (mul_left_cancel₀ (show (s : ℝ) ≠ 0 from fun e ↦ h0 (Subtype.ext e)) ht)

end Geo

end TopologyByExample.CellLike
