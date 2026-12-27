/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Weighted
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Control
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
# Correcting a deficit in a weighted shell

One coordinate of unit weight suffices to reach the shell. The
squared displacement is at most the deficit in the constraint,
giving uniform estimates on extensions and on Hausdorff distance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp unitInterval

namespace TopologyByExample.Banach.Pixley

variable {ι J : Type*} [Fintype J] {e : J ↪ ι} {w v : J → I} {a : ℝ}
  {z y : ℓ¹(ι, ℝ)} {i : J}

/-- New entry at a label of unit weight. -/
def filledEntry (e : J ↪ ι) (w : J → I) (a : ℝ) (i : J) (z : ℓ¹(ι, ℝ)) : ℝ :=
  Real.sqrt (z (e i) ^ 2 + max 0 (a - weighted e w z))

theorem filledEntry_sq :
    filledEntry e w a i z ^ 2 = z (e i) ^ 2 + max 0 (a - weighted e w z) :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (le_max_left _ _))

theorem filledEntry_le_one (hi : w i = 1) (ha : a ≤ 1) (hz : z ∈ fullBox ι) :
    filledEntry e w a i z ≤ 1 := by
  apply Real.sqrt_le_one.mpr
  rw [add_max, add_zero]
  refine max_le (by nlinarith [(hz (e i)).1, (hz (e i)).2]) ?_
  linarith [sq_le_weighted (e := e) hi z]

variable [DecidableEq ι]

/-- Increase one entry so that the weighted sum attains the threshold. -/
def fillDeficit (e : J ↪ ι) (w : J → I) (a : ℝ) (i : J) (z : ℓ¹(ι, ℝ)) : ℓ¹(ι, ℝ) :=
  z + lp.single 1 (e i) (filledEntry e w a i z - z (e i))

theorem fillDeficit_self : fillDeficit e w a i z (e i) = filledEntry e w a i z := by
  change z (e i) + lp.single (E := fun _ : ι ↦ ℝ) 1 (e i) _ (e i) = _
  rw [lp.single_apply_self, add_sub_cancel]

theorem fillDeficit_other {j : ι} (h : j ≠ e i) : fillDeficit e w a i z j = z j := by
  change z j + lp.single (E := fun _ : ι ↦ ℝ) 1 (e i) _ j = _
  rw [lp.single_apply_ne 1 (e i) _ h, add_zero]

theorem continuous_fillDeficit (e : J ↪ ι) (w : J → I) (a : ℝ) (i : J) :
    Continuous (fillDeficit e w a i) := by
  have h : Continuous (filledEntry e w a i) := (((continuous_entry (e i)).pow 2).add
    (continuous_const.max (continuous_const.sub (continuous_weighted e w)))).sqrt
  exact continuous_id.add ((lp.singleContinuousLinearMap ℝ (fun _ : ι ↦ ℝ) 1 (e i)).continuous.comp
    (h.sub (continuous_entry (e i))))

theorem fillDeficit_mem (hi : w i = 1) (ha : a ≤ 1) (hz : z ∈ fullBox ι) :
    fillDeficit e w a i z ∈ weightedShell e w a := by
  refine ⟨fun j ↦ ?_, ?_⟩
  · rcases eq_or_ne j (e i) with rfl | h
    · rw [fillDeficit_self]
      exact ⟨Real.sqrt_nonneg _, filledEntry_le_one hi ha hz⟩
    rw [fillDeficit_other h]
    exact hz j
  · change a ≤ weighted e w _
    have he : weighted e w (fillDeficit e w a i z) - weighted e w z =
        max 0 (a - weighted e w z) := by
      unfold weighted
      rw [← Finset.sum_sub_distrib, Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
      · rw [fillDeficit_self, filledEntry_sq, hi]
        simp [weighted]
      · intro j _ hj
        rw [fillDeficit_other (e.injective.ne hj), sub_self]
    linarith [le_max_right (0 : ℝ) (a - weighted e w z)]

theorem fillDeficit_fixes (hz : z ∈ weightedShell e w a) : fillDeficit e w a i z = z := by
  have he : filledEntry e w a i z = z (e i) := by
    rw [filledEntry, max_eq_left (sub_nonpos.mpr hz.2), add_zero,
      Real.sqrt_sq (hz.1 (e i)).1]
  rw [fillDeficit, he, sub_self, lp.single_zero, add_zero]

theorem fillDeficit_move (hz : z ∈ fullBox ι) :
    dist (fillDeficit e w a i z) z ^ 2 ≤ max 0 (a - weighted e w z) := by
  rw [dist_eq_norm, fillDeficit, add_sub_cancel_left, lp.norm_single zero_lt_one,
    Real.norm_eq_abs, sq_abs]
  have hn : 0 ≤ filledEntry e w a i z := Real.sqrt_nonneg _
  have he := filledEntry_sq (e := e) (w := w) (a := a) (i := i) (z := z)
  have hh : z (e i) ≤ filledEntry e w a i z := by
    nlinarith [le_max_left (0 : ℝ) (a - weighted e w z)]
  nlinarith [(hz (e i)).1]

/-- All weighted shells admitting a unit weight enjoy the same
uniform retraction estimate. -/
def weightedRetraction (e : J ↪ ι) (hi : w i = 1) (ha : a ≤ 1) :
    ControlledRetraction (weightedShell e w a) where
  carrier := fullBox ι
  convex := convex_fullBox
  closed := isClosed_fullBox
  subset := inter_subset_left
  r := fillDeficit e w a i
  continuous := continuous_fillDeficit _ _ _ _
  mapsTo := fun _ hz ↦ fillDeficit_mem hi ha hz
  fixes := fun _ hz ↦ fillDeficit_fixes hz
  move := by
    intro z hz y hy
    rw [dist_comm z y]
    exact (fillDeficit_move hz).trans (max_le (by positivity)
      ((sub_le_sub hy.2 le_rfl).trans (weighted_sub_le_dist e w hy.1 hz)))

omit [DecidableEq ι] in
theorem near_weightedShell (hi : w i = 1) (ha : a ≤ 1) (hz : z ∈ fullBox ι)
    {ε : ℝ} (hp : 0 < ε) (h : a - weighted e w z < ε ^ 2) :
    ∃ y ∈ weightedShell e w a, dist z y < ε := by
  classical
  refine ⟨_, fillDeficit_mem hi ha hz, ?_⟩
  rw [dist_comm]
  exact lt_of_pow_lt_pow_left₀ 2 hp.le ((fillDeficit_move hz).trans_lt
    (max_lt (by positivity) h))

omit [DecidableEq ι] in
theorem near_weightedShell_of_weights (hi : w i = 1) (ha : a ≤ 1)
    (hz : z ∈ weightedShell e v a) {ε : ℝ} (hp : 0 < ε)
    (h : ∑ j, dist (v j) (w j) < ε ^ 2) :
    ∃ y ∈ weightedShell e w a, dist z y < ε :=
  near_weightedShell hi ha hz.1 hp
    (((sub_le_sub hz.2 le_rfl).trans (weighted_sub_le_weights e v w hz.1)).trans_lt h)

/-- The full box also admits the required uniform estimate. -/
def fullBoxRetraction (ι : Type*) : ControlledRetraction (fullBox ι) where
  carrier := fullBox ι
  convex := convex_fullBox
  closed := isClosed_fullBox
  subset := Subset.rfl
  r := id
  continuous := continuous_id
  mapsTo := mapsTo_id _
  fixes := fun _ _ ↦ rfl
  move := by
    intro z _ y _
    simp only [id, dist_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
    positivity

end TopologyByExample.Banach.Pixley
