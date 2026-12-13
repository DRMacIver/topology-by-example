/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Scalar
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Main
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Scaled projections of the varying-degree inverse limit

We use the base of L. Wiman's periodic-point-free example. Multiplying coordinate
`i` by the degree `N i` makes a lap have length one at every level. The scalar
perturbations respect the corresponding folding relations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The size of a scaled coordinate. -/
def width (i : ℕ) : ℝ := N i

theorem width_zero : width 0 = 1 := by simp [width, N]

theorem width_one (i : ℕ) : 1 ≤ width i := by
  unfold width
  exact_mod_cast N_pos i

theorem width_pos (i : ℕ) : 0 < width i := zero_lt_one.trans_le (width_one i)

theorem width_succ (i : ℕ) : width (i + 1) = width i * deg i := by
  simp [width, N]

theorem six_dvd_deg (i : ℕ) : 6 ∣ deg i :=
  (show Nat.Coprime 2 3 by decide).mul_dvd_of_dvd_of_dvd
    (two_dvd_deg i) (prime_dvd_deg Nat.prime_three (by omega))

theorem width_growth (i : ℕ) : 6 * width i ≤ width (i + 1) := by
  have : (6 : ℝ) ≤ deg i := by exact_mod_cast Nat.le_of_dvd (deg_pos i) (six_dvd_deg i)
  rw [width_succ, mul_comm]
  exact mul_le_mul_of_nonneg_left this (width_pos _).le

theorem exists_width_gt (x : ℝ) : ∃ i, x < width i := by
  obtain ⟨i, hi⟩ := exists_nat_gt x
  refine ⟨i, hi.trans_le ?_⟩
  clear hi
  induction i with
  | zero => exact (Nat.cast_zero (R := ℝ)) ▸ (width_pos _).le
  | succ i ih =>
    push_cast
    linarith [width_growth i, width_one i]

/-- A projection with the length scale of the principal ray. -/
def coord (i : ℕ) : C(Base, ℝ) where
  toFun x := width i * x.val i
  continuous_toFun := continuous_const.mul
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))

theorem coord_mem (i : ℕ) (x : Base) : coord i x ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (x.val i).property.1,
    mul_le_of_le_one_right (width_pos i).le (x.val i).property.2⟩

theorem coord_zero (x : Base) : coord 0 x = (x.val 0 : ℝ) := by
  change width 0 * _ = _
  simp [width, N]

theorem coord_ext {x y : Base} (h : ∀ i, coord i x = coord i y) : x = y := by
  exact Subtype.ext (funext fun i => Subtype.ext (mul_left_cancel₀ (width_pos i).ne' (h i)))

/-- Folding the real line onto the full range of the scaled projection. -/
def saw (i : ℕ) (t : ℝ) : ℝ := width i * fold (t / width i)

theorem continuous_saw (i : ℕ) : Continuous (saw i) :=
  continuous_const.mul (continuous_fold.comp (continuous_id.div_const _))

theorem saw_eq_iff {i : ℕ} {t s : ℝ} (hs : s ∈ Icc 0 (width i)) :
    saw i t = s ↔ ∃ k : ℤ, t = 2 * width i * k + s ∨ t = 2 * width i * k - s := by
  have h := width_pos i
  have hv : s / width i ∈ unitInterval :=
    ⟨div_nonneg hs.1 h.le, (div_le_one h).mpr hs.2⟩
  rw [saw, mul_comm, ← eq_div_iff h.ne', fold_eq_iff hv]
  refine exists_congr fun k => or_congr ?_ ?_
  · field_simp
  · field_simp

theorem saw_mem (i : ℕ) (t : ℝ) : saw i t ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (fold_mem_unitInterval _).1,
    mul_le_of_le_one_right (width_pos i).le (fold_mem_unitInterval _).2⟩

theorem saw_eq_self {i : ℕ} {s : ℝ} (hs : s ∈ Icc 0 (width i)) : saw i s = s :=
  (saw_eq_iff hs).mpr ⟨0, Or.inl (by simp)⟩

theorem saw_eq_abs {i : ℕ} {t : ℝ} (ht : |t| ≤ width i) : saw i t = |t| := by
  apply (saw_eq_iff ⟨abs_nonneg t, ht⟩).mpr
  refine ⟨0, ?_⟩
  rcases le_total 0 t with h | h
  · exact Or.inl (by simp [abs_of_nonneg h])
  · exact Or.inr (by simp [abs_of_nonpos h])

theorem saw_period (i : ℕ) (k : ℤ) (t : ℝ) : saw i (2 * width i * k + t) = saw i t := by
  rw [saw_eq_iff (saw_mem i t)]
  obtain ⟨j, h | h⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact ⟨k + j, Or.inl (by push_cast; linear_combination h)⟩
  · exact ⟨k + j, Or.inr (by push_cast; linear_combination h)⟩

theorem saw_neg (i : ℕ) (t : ℝ) : saw i (-t) = saw i t := by
  rw [saw, neg_div, fold_neg, saw]

theorem saw_le_abs (i : ℕ) (t : ℝ) : saw i t ≤ |t| := by
  rcases le_total |t| (width i) with h | h
  · exact (saw_eq_abs h).le
  · exact (saw_mem i t).2.trans h

private theorem saw_le_add (i : ℕ) (x y : ℝ) : saw i x ≤ saw i y + |x - y| := by
  obtain ⟨k, h | h⟩ := (saw_eq_iff (saw_mem i y)).mp rfl
  · have H := (saw_le_abs i _).trans (abs_add_le (saw i y) (x - y))
    rw [abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (saw i y + (x - y)) = x by linarith] at H
    exact H
  · have H := (saw_le_abs i _).trans (abs_add_le (-saw i y) (x - y))
    rw [abs_neg, abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (-saw i y + (x - y)) = x by linarith] at H
    exact H

theorem saw_lipschitz (i : ℕ) (x y : ℝ) : |saw i x - saw i y| ≤ |x - y| := by
  have h := saw_le_add i y x
  rw [abs_sub_comm y x] at h
  exact abs_le.mpr ⟨by linarith, by linarith [saw_le_add i x y]⟩

theorem coord_le {i j : ℕ} (h : i ≤ j) (x : Base) : coord i x = saw i (coord j x) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  change width i * (x.val i : ℝ) =
    width i * fold (width (i + d) * (x.val (i + d) : ℝ) / width i)
  have hw : width (i + d) = width i * Nrel i d := by simp [width, N_add i d]
  rw [coord_eq_gfold_Nrel x i d, coe_gfold, hw, mul_assoc,
    mul_div_cancel_left₀ _ (width_pos i).ne']

theorem Scalar.saw_apply (v : Scalar) (i : ℕ) (t : ℝ) :
    saw i (v.u (saw i t)) = saw i (v.u t) := by
  have h (k : ℤ) (s : ℝ) :
      saw i (v.u (2 * width i * k + s)) = saw i (v.u s) := by
    rw [show 2 * width i * k = 2 * (((N i : ℤ) * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, v.period,
      show 4 * (((N i : ℤ) * k : ℤ) : ℝ) = 2 * width i * ((2 * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, saw_period]
  obtain ⟨k, hk | hk⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact (h k (saw i t)).symm.trans (congrArg (fun x => saw i (v.u x)) hk.symm)
  · rw [sub_eq_add_neg] at hk
    have H := h k (-saw i t)
    rw [← hk, v.odd, saw_neg] at H
    exact H.symm

/-- An interval missing a prescribed value after folding has bounded diameter. -/
theorem diam_le_of_saw_omits {i : ℕ} {I : Set ℝ} (hc : IsConnected I) {s : ℝ}
    (hs : s ∈ Icc 0 (width i)) (hm : s ∉ saw i '' I) : Metric.diam I ≤ 2 * width i := by
  have hw := width_pos i
  have aux (x y : ℝ) (hx : x ∈ I) (hy : y ∈ I) : y - x ≤ 2 * width i := by
    by_contra! h
    let k := ⌊(x - s) / (2 * width i)⌋ + 1
    have hk : (k : ℝ) = ↑⌊(x - s) / (2 * width i)⌋ + (1 : ℝ) := by simp [k]
    have ha := (div_lt_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.lt_floor_add_one ((x - s) / (2 * width i)))
    have hb := (le_div_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.floor_le ((x - s) / (2 * width i)))
    refine hm ⟨2 * width i * k + s, hc.isPreconnected.ordConnected.out hx hy ?_,
      (saw_eq_iff hs).mpr ⟨k, Or.inl rfl⟩⟩
    rw [hk]
    constructor <;> linarith
  refine Metric.diam_le_of_forall_dist_le (by positivity) fun x hx y hy => ?_
  rw [Real.dist_eq, abs_le]
  exact ⟨by linarith [aux x y hx hy], aux y x hy hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
