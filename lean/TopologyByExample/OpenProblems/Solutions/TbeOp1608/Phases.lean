/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Coordinates
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.MetricSpace.Contracting

/-!
# Prescribing phases along a tail of a class

Choose affine branches of the periodic wave and solve for the phases of all
successive coordinates simultaneously by a contraction of bounded sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

open scoped NNReal

/-- The point with phase `s` on the rising branch selected by the center and level. -/
def slot (y : Plane) (i : ℕ) (s : unitInterval) : ℝ :=
  start (scale i * coord (i + 2) y) + (s : ℝ) / 8

/-- The wave is affine with full range on a selected branch. -/
theorem wave_slot (y : Plane) (i : ℕ) (s : unitInterval) : wave (slot y i s) = s :=
  wave_start _ _

private theorem slot_close (y : Plane) (i : ℕ) (s : unitInterval) :
    |slot y i s - coord i y| ≤ 1 := by
  have h := start_bounds (scale i * coord (i + 2) y) s
  have hw := wave_mem (coord (i + 1) y)
  unfold slot
  rw [coord_eq i y, abs_le]
  constructor <;> linarith [hw.1, hw.2]

private abbrev Phases := BoundedContinuousFunction ℕ unitInterval

private def nextValue (y : Plane) (t : Phases) (i : ℕ) : ℝ :=
  slot y i (t i) - scale i * slot y (i + 2) (t (i + 2))

private theorem next_mem (y : Plane) (t : Phases) (i : ℕ) : nextValue y t i ∈ unitInterval := by
  have h := start_bounds (scale i * coord (i + 2) y) (t i)
  have he : |scale i * (slot y (i + 2) (t (i + 2)) - coord (i + 2) y)| ≤ 1 / 128 := by
    rw [abs_mul, abs_of_pos (scale_pos i)]
    exact (mul_le_of_le_one_right (scale_pos i).le (slot_close y (i + 2) _)).trans
      (scale_bound i)
  unfold nextValue
  rw [slot]
  constructor <;> linarith [(abs_le.mp he).1, (abs_le.mp he).2]

private def update (y : Plane) (N : ℕ) (s : unitInterval) (t : Phases) : ℕ → unitInterval
  | 0 => s
  | i + 1 => if N ≤ i then ⟨nextValue y t i, next_mem y t i⟩ else s

private def op (y : Plane) (N : ℕ) (s : unitInterval) (t : Phases) : Phases :=
  BoundedContinuousFunction.mkOfDiscrete (update y N s t) 1 fun i j ↦ by
    rw [Subtype.dist_eq, Real.dist_eq, abs_le]
    have h := (update y N s t i).prop
    have h' := (update y N s t j).prop
    constructor <;> linarith [h.1, h.2, h'.1, h'.2]

private theorem slot_bound (y : Plane) (t t' : Phases) (i : ℕ) :
    |slot y i (t i) - slot y i (t' i)| ≤ dist t t' / 8 := by
  have h : dist (t i) (t' i) ≤ dist t t' := BoundedContinuousFunction.dist_coe_le_dist i
  rw [Subtype.dist_eq, Real.dist_eq, abs_le] at h
  unfold slot
  rw [abs_le]
  constructor <;> linarith [h.1, h.2]

private theorem next_bound (y : Plane) (t t' : Phases) (i : ℕ) :
    |nextValue y t i - nextValue y t' i| ≤ 1 / 2 * dist t t' := by
  have h := slot_bound y t t' i
  have h' := slot_bound y t t' (i + 2)
  have hs : |scale i * (slot y (i + 2) (t (i + 2)) - slot y (i + 2) (t' (i + 2)))| ≤
      dist t t' / 8 := by
    rw [abs_mul, abs_of_pos (scale_pos i)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith [scale_bound i])).trans h'
  unfold nextValue
  rw [abs_le]
  constructor <;> linarith [(abs_le.mp h).1, (abs_le.mp h).2, (abs_le.mp hs).1,
    (abs_le.mp hs).2, dist_nonneg (x := t) (y := t')]

private theorem contraction (y : Plane) (N : ℕ) (s : unitInterval) :
    ContractingWith (⟨1 / 2, by norm_num⟩ : ℝ≥0) (op y N s) := by
  refine ⟨by change (1 / 2 : ℝ) < 1; norm_num,
    LipschitzWith.of_dist_le_mul fun t t' ↦ ?_⟩
  rw [BoundedContinuousFunction.dist_le_iff_of_nonempty]
  intro j
  change dist (update y N s t j) (update y N s t' j) ≤ (1 / 2 : ℝ) * dist t t'
  cases j with
  | zero => rw [update, update, dist_self]; positivity
  | succ i =>
    by_cases hi : N ≤ i
    · rw [update, update, ite_eq_left hi, ite_eq_left hi, Subtype.dist_eq, Real.dist_eq]
      exact next_bound y t t' i
    · rw [update, update, ite_eq_right hi, ite_eq_right hi, dist_self]
      positivity

private theorem realize (N : ℕ) (w : ℕ → ℝ)
    (hw : ∀ i ≥ N, w i = wave (w (i + 1)) + scale i * w (i + 2)) :
    ∃ z : Plane, ∀ i ≥ N, coord i z = w i := by
  obtain ⟨z, hz⟩ := (chart N).surjective (w N, w (N + 1))
  have h (i : ℕ) (hi : N ≤ i) : coord i z = w i ∧ coord (i + 1) z = w (i + 1) := by
    induction i, hi using Nat.le_induction with
    | base => exact ⟨congrArg Prod.fst hz, congrArg Prod.snd hz⟩
    | succ i hi ih =>
      refine ⟨ih.2, mul_left_cancel₀ (scale_pos i).ne' ?_⟩
      have he := coord_eq i z
      rw [ih.1, ih.2] at he
      exact add_left_cancel (he.symm.trans (hw i hi))
  exact ⟨z, fun i hi ↦ (h i hi).1⟩

/-- Every phase occurs at a given starting level of a class, and the later coordinates
can all be kept in the selected affine branches. -/
theorem prescribe (y : Plane) (N : ℕ) (s : unitInterval) :
    ∃ z : Plane, Rel y z ∧ coord N z = slot y N s ∧
      ∀ i ≥ N, ∃ t : unitInterval, coord i z = slot y i t := by
  have h := contraction y N s
  let t := h.fixedPoint (op y N s)
  have ht (i : ℕ) : update y N s t i = t i :=
    congrArg (fun u : Phases ↦ u i) h.fixedPoint_isFixedPt
  have htN : t N = s := by
    rw [← ht N]
    cases N with
    | zero => rfl
    | succ i => exact ite_eq_right (Nat.not_succ_le_self _)
  let w (i : ℕ) := slot y i (t i)
  have hw (i : ℕ) (hi : N ≤ i) : w i = wave (w (i + 1)) + scale i * w (i + 2) := by
    have hh := ht (i + 1)
    rw [update, ite_eq_left hi] at hh
    unfold w
    rw [wave_slot]
    have he : nextValue y t i = (t (i + 1) : ℝ) := congrArg Subtype.val hh
    rw [← he, nextValue, sub_add_cancel]
  obtain ⟨z, hz⟩ := realize N w hw
  refine ⟨z, rel_of_tail (N := N) ?_, ?_, fun i hi ↦ ⟨t i, hz i hi⟩⟩
  · intro i hi
    rw [abs_sub_comm, hz i hi]
    exact (slot_close y i (t i)).trans (by norm_num)
  · simp only [hz N le_rfl, w, htN]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
