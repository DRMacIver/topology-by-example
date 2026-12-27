/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.LowHeights
public import TopologyByExample.Theorems.HigmanCores.Group.MiddleHeights
public import TopologyByExample.Theorems.HigmanCores.Group.HighHeights

/-!
# Cardinality and Euler number of every core

A weighting summing to one on each principal upper set is uniquely
determined from the top down and equals the upper height function.
Summing the common weights over the retained points gives three.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch FiniteT0

/-- The defining equations on principal upper sets characterize upper heights. -/
theorem weight_eq_upHeight {X : Type*} [PartialOrder X] [Fintype X] [DecidableLE X]
    [DecidableLT X] (w : X → ℤ) (hw : ∀ x, (∑ y, if x ≤ y then w y else 0) = 1)
    (x : X) : w x = upHeight x := by
  classical
  have wf : WellFounded ((· > ·) : X → X → Prop) := wellFounded_gt
  induction x using WellFounded.induction wf with
  | h x ih =>
    have he : Finset.univ.filter (x ≤ ·) = insert x (Finset.univ.filter (x < ·)) := by
      ext y
      simp [le_iff_eq_or_lt, eq_comm]
    have hs := hw x
    rw [← Finset.sum_filter, he, Finset.sum_insert (by simp)] at hs
    rw [upHeight_eq, eq_sub_iff_add_eq]
    refine Eq.trans ?_ hs
    apply congrArg (w x + ·)
    exact Finset.sum_congr rfl fun y hy ↦ (ih y (Finset.mem_filter.mp hy).2).symm

private theorem weights_ok {x : ℕ} (hx : x < ambient.n) : column x = 1 := by
  rw [ambient_n] at hx
  by_cases h : x < 120
  · exact of_decide_eq_true (natAll_sound low_columns x h)
  by_cases hh : x < 240
  · have he : column (x - 120 + 120) = 1 :=
      of_decide_eq_true (natAll_sound middle_columns (x - 120) (by omega))
    rwa [Nat.sub_add_cancel (by omega : 120 ≤ x)] at he
  have he : column (x - 240 + 240) = 1 :=
    of_decide_eq_true (natAll_sound high_columns (x - 240) (by omega))
  rwa [Nat.sub_add_cancel (by omega : 240 ≤ x)] at he

set_option maxRecDepth 6000 in
-- Sum the heights and count the retained vertices in each core.
private theorem totals_ok :
    ∀ j : Fin 40, total j.val weight = 3 ∧ total j.val (fun _ ↦ 1) = 296 := by
  decide +kernel

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

namespace TopologyByExample.FinitePoset.HigmanCores

open EdgeLabels MapSearch FiniteT0

theorem card (i : Fin 40) : Nat.card (Core i) = 296 := by
  let _ := Fintype.ofFinite (Core i)
  have h := sum_core i (fun _ ↦ 1)
  rw [(totals_ok i).2] at h
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at h
  rw [Nat.card_eq_fintype_card]
  exact_mod_cast h

theorem euler (i : Fin 40) : eulerNumber (Core i) = 3 := by
  classical
  let _ := Fintype.ofFinite (Core i)
  have h (x : Core i) : (∑ y : Core i, if x ≤ y then weight (idx y) else 0) = 1 :=
    (height_recurrence i x).trans (weights_ok x.val.lt)
  rw [eulerNumber_eq_sum_upHeight, ← (totals_ok i).1, ← sum_core]
  exact Finset.sum_congr rfl fun x _ ↦ (weight_eq_upHeight (fun y ↦ weight (idx y)) h x).symm

end TopologyByExample.FinitePoset.HigmanCores
