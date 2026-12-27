/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Box
import Mathlib.Tactic.Linarith

/-!
# Weighted shells in the positive box of ℓ¹

Weight a finite set of coordinates and impose a lower bound on
their weighted sum of squares. Increasing the weights enlarges
the set continuously, and a label of weight one permits a small
correction into the set. All other coordinates remain available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric
open scoped lp unitInterval

namespace TopologyByExample.Banach.Pixley

variable {ι J : Type*} [Fintype J] {e : J ↪ ι} {w v : J → I} {a : ℝ}
  {x y : ℓ¹(ι, ℝ)}

/-- The whole positive coordinate box. -/
def fullBox (ι : Type*) : Set ℓ¹(ι, ℝ) := {z | ∀ i, z i ∈ Icc (0 : ℝ) 1}

theorem zero_mem_fullBox : (0 : ℓ¹(ι, ℝ)) ∈ fullBox ι :=
  fun _ ↦ ⟨le_rfl, zero_le_one⟩

theorem convex_fullBox : Convex ℝ (fullBox ι) :=
  fun _ hx _ hy _ _ ha hb he i ↦ (convex_Icc (0 : ℝ) 1) (hx i) (hy i) ha hb he

theorem isClosed_fullBox : IsClosed (fullBox ι) := by
  simp only [fullBox, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_Icc.preimage (continuous_entry i)

/-- Weighted sum of the squares on a finite list of labels. -/
def weighted (e : J ↪ ι) (w : J → I) (z : ℓ¹(ι, ℝ)) :=
  ∑ i, (w i : ℝ) * z (e i) ^ 2

/-- The corresponding weighted shell, without support restrictions. -/
def weightedShell (e : J ↪ ι) (w : J → I) (a : ℝ) :=
  fullBox ι ∩ {z | a ≤ weighted e w z}

theorem continuous_weighted (e : J ↪ ι) (w : J → I) :
    Continuous (weighted e w) :=
  continuous_finsetSum _ (fun i _ ↦ continuous_const.mul ((continuous_entry (e i)).pow 2))

theorem isClosed_weightedShell (e : J ↪ ι) (w : J → I) (a : ℝ) :
    IsClosed (weightedShell e w a) :=
  isClosed_fullBox.inter (isClosed_le continuous_const (continuous_weighted e w))

theorem weighted_nonneg (e : J ↪ ι) (w : J → I) (z : ℓ¹(ι, ℝ)) : 0 ≤ weighted e w z :=
  Finset.sum_nonneg fun i _ ↦ mul_nonneg (w i).property.1 (sq_nonneg _)

theorem sq_le_weighted {i : J} (hi : w i = 1) (z : ℓ¹(ι, ℝ)) :
    z (e i) ^ 2 ≤ weighted e w z := by
  have h := Finset.single_le_sum (f := fun j ↦ (w j : ℝ) * z (e j) ^ 2)
    (fun j _ ↦ mul_nonneg (w j).property.1 (sq_nonneg _)) (Finset.mem_univ i)
  rw [hi] at h
  change (1 : ℝ) * z (e i) ^ 2 ≤ weighted e w z at h
  rwa [one_mul] at h

theorem sum_norm_entries_le (e : J ↪ ι) (z : ℓ¹(ι, ℝ)) :
    ∑ i, ‖z (e i)‖ ≤ ‖z‖ := by
  have h := sum_le_hasSum (Finset.univ.map e) (fun _ _ ↦ norm_nonneg _) (hasSum_norm_one z)
  rwa [Finset.sum_map] at h

/-- Changing the sequence in the positive box changes its
weighted sum of squares by at most twice the distance. -/
theorem weighted_sub_le_dist (e : J ↪ ι) (w : J → I) (hx : x ∈ fullBox ι)
    (hy : y ∈ fullBox ι) : weighted e w x - weighted e w y ≤ 2 * dist x y := by
  unfold weighted
  rw [← Finset.sum_sub_distrib, dist_eq_norm]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (sum_norm_entries_le e (x - y)) (by norm_num))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ ↦ ?_
  change _ ≤ 2 * ‖x (e i) - y (e i)‖
  rw [← mul_sub, sq_sub_sq, ← mul_assoc, Real.norm_eq_abs]
  have hn := add_nonneg (hx (e i)).1 (hy (e i)).1
  have hle : (w i : ℝ) * (x (e i) + y (e i)) ≤ 2 :=
    (mul_le_of_le_one_left hn (w i).property.2).trans (by
      linarith [(hx (e i)).2, (hy (e i)).2])
  rw [mul_comm, mul_comm (2 : ℝ)]
  exact mul_le_mul (le_abs_self _) hle (mul_nonneg (w i).property.1 hn) (abs_nonneg _)

/-- Changing the weights has an estimate uniform over the whole box. -/
theorem weighted_sub_le_weights (e : J ↪ ι) (w v : J → I) (hx : x ∈ fullBox ι) :
    weighted e w x - weighted e v x ≤ ∑ i, dist (w i) (v i) := by
  unfold weighted
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun i _ ↦ ?_
  change _ ≤ dist (w i : ℝ) (v i : ℝ)
  rw [← sub_mul, Real.dist_eq]
  exact (mul_le_mul_of_nonneg_right (le_abs_self _) (sq_nonneg _)).trans
    (mul_le_of_le_one_right (abs_nonneg _) (by nlinarith [(hx (e i)).1, (hx (e i)).2]))

end TopologyByExample.Banach.Pixley
