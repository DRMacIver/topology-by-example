/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3091.Cover
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Continuous peaks that detect exact open sets by distance

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

private theorem peak_exists {U : Set X} (ho : IsOpen U) {c : X} (hc : c ∈ U) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧
      (∀ x, 0 < f x ↔ x ∈ U) ∧ ∀ x, f x = 1 ↔ x = c := by
  classical
  let a (x : X) : ℝ := if U = univ then 1 else infDist x Uᶜ
  have ac : Continuous a := by
    by_cases h : U = univ
    · simpa [a, h] using (continuous_const : Continuous (fun _ : X ↦ (1 : ℝ)))
    · simpa [a, h] using continuous_infDist_pt Uᶜ
  have an (x : X) : 0 ≤ a x := by
    dsimp [a]
    split
    · norm_num
    · exact infDist_nonneg
  have ap (x : X) : 0 < a x ↔ x ∈ U := by
    by_cases h : U = univ
    · simp [a, h]
    · simpa [a, h] using (ho.isClosed_compl.notMem_iff_infDist_pos (Set.nonempty_compl.mpr h)
        (x := x)).symm
  have dp (x : X) : 0 < a x + dist x c := by
    by_cases h : x = c
    · simpa [h] using (ap c).mpr hc
    · exact add_pos_of_nonneg_of_pos (an x) (dist_pos.mpr h)
  refine ⟨fun x ↦ a x / (a x + dist x c),
    ac.div (ac.add (continuous_id.dist continuous_const)) (fun x ↦ (dp x).ne'), ?_, ?_, ?_⟩
  · intro x
    exact ⟨div_nonneg (an x) (dp x).le, (div_le_one (dp x)).mpr
      (by linarith [dist_nonneg (x := x) (y := c)])⟩
  · intro x
    rw [lt_div_iff₀ (dp x), zero_mul, ap]
  · intro x
    rw [div_eq_one_iff_eq (dp x).ne', eq_comm (a := a x), add_eq_left, dist_eq_zero]

/-- The continuous peak for an open set in a colored cover. -/
def peak (C : ColoredCover X) (i : C.I) : X → ℝ :=
  (peak_exists (C.opened i) (C.center_mem i)).choose

private theorem peak_spec (C : ColoredCover X) (i : C.I) : Continuous (peak C i) ∧
    (∀ x, 0 ≤ peak C i x ∧ peak C i x ≤ 1) ∧ (∀ x, 0 < peak C i x ↔ x ∈ C.U i) ∧
    ∀ x, peak C i x = 1 ↔ x = C.center i :=
  (peak_exists (C.opened i) (C.center_mem i)).choose_spec

private theorem vanishes (C : ColoredCover X) (i : C.I) {x : X} (h : x ∉ C.U i) :
    peak C i x = 0 := le_antisymm (le_of_not_gt (fun hp ↦ h ((peak_spec C i).2.2.1 x |>.mp hp)))
  ((peak_spec C i).2.1 x).1

private theorem at_center (C : ColoredCover X) (i : C.I) : peak C i (C.center i) = 1 :=
  ((peak_spec C i).2.2.2 _).mpr rfl

/-- Supremum of the coordinate distances of a finite-at-each-point family of peaks. -/
def gauge (C : ColoredCover X) (x y : X) : ℝ := ⨆ i, dist (peak C i x) (peak C i y)

private theorem peak_dist_le (C : ColoredCover X) (i : C.I) (x y : X) :
    dist (peak C i x) (peak C i y) ≤ 1 := by
  obtain ⟨hx, hx'⟩ := (peak_spec C i).2.1 x
  obtain ⟨hy, hy'⟩ := (peak_spec C i).2.1 y
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith

private theorem attained (C : ColoredCover X) (x y : X) :
    ∃ i, gauge C x y = dist (peak C i x) (peak C i y) := by
  classical
  let f (i : C.I) := dist (peak C i x) (peak C i y)
  let T := {i | x ∈ C.U i} ∪ {i | y ∈ C.U i}
  have ht : T.Finite := (C.finiteNear.point_finite x).union (C.finiteNear.point_finite y)
  have hr : (range f).Finite := ((ht.image f).insert 0).subset (by
    rintro _ ⟨i, rfl⟩
    by_cases h : i ∈ T
    · exact Or.inr (mem_image_of_mem f h)
    · exact Or.inl (by
        simp only [T, mem_union, mem_ofPred_eq, not_or] at h
        simp [f, vanishes C i h.1, vanishes C i h.2]))
  obtain ⟨i₀, -⟩ := C.covers x
  obtain ⟨z, hz, hmax⟩ := hr.exists_maximal ⟨f i₀, mem_range_self _⟩
  obtain ⟨i, rfl⟩ := hz
  refine ⟨i, (show sSup (range f) = f i from IsGreatest.csSup_eq ⟨mem_range_self i, ?_⟩)⟩
  intro a ha
  exact le_of_not_gt fun h ↦ h.not_ge (hmax ha h.le)

private theorem coord_le (C : ColoredCover X) (i : C.I) (x y : X) :
    dist (peak C i x) (peak C i y) ≤ gauge C x y :=
  le_ciSup (f := fun j ↦ dist (peak C j x) (peak C j y))
    ⟨1, by rintro _ ⟨j, rfl⟩; exact peak_dist_le C j x y⟩ i

/-- The gauge is a bounded pseudometric and its balls are neighborhoods of their centers. -/
theorem gauge_spec (C : ColoredCover X) :
    (∀ x y, 0 ≤ gauge C x y ∧ gauge C x y ≤ 1) ∧
    (∀ x, gauge C x x = 0) ∧ (∀ x y, gauge C x y = gauge C y x) ∧
    (∀ x y z, gauge C x z ≤ gauge C x y + gauge C y z) ∧
    ∀ x (ε : ℝ), 0 < ε → ∀ᶠ y in 𝓝 x, gauge C x y < ε := by
  refine ⟨fun x y ↦ ?_, fun x ↦ ?_, fun x y ↦ ?_, fun x y z ↦ ?_, fun x ε he ↦ ?_⟩
  · obtain ⟨i, hi⟩ := attained C x y
    exact hi ▸ ⟨dist_nonneg, peak_dist_le C i x y⟩
  · obtain ⟨i, hi⟩ := attained C x x
    simpa using hi
  · simp only [gauge, dist_comm]
  · obtain ⟨i, hi⟩ := attained C x z
    rw [hi]
    exact (dist_triangle _ (peak C i y) _).trans (add_le_add (coord_le C i x y) (coord_le C i y z))
  · obtain ⟨T, hT, ht⟩ := C.finiteNear x
    have hx := mem_of_mem_nhds hT
    have ev (i : C.I) : ∀ᶠ y in 𝓝 x, dist (peak C i x) (peak C i y) < ε :=
      (isOpen_lt (continuous_const.dist (peak_spec C i).1) continuous_const).mem_nhds (by simpa)
    filter_upwards [hT, ht.eventually_all.mpr (fun i _ ↦ ev i)] with y hy hy'
    obtain ⟨i, hi⟩ := attained C x y
    rw [hi]
    by_cases h : (C.U i ∩ T).Nonempty
    · exact hy' i h
    · simpa [vanishes C i (fun a ↦ h ⟨x, a, hx⟩), vanishes C i (fun a ↦ h ⟨y, a, hy⟩)] using he

/-- The open unit ball of the gauge at the private center is exactly the cover member. -/
theorem gauge_ball (C : ColoredCover X) (i : C.I) (x : X) :
    gauge C (C.center i) x < 1 ↔ x ∈ C.U i := by
  constructor
  · intro h
    have hl := (coord_le C i (C.center i) x).trans_lt h
    rw [at_center, Real.dist_eq, abs_lt] at hl
    exact ((peak_spec C i).2.2.1 x).mp (by linarith [hl.2])
  · intro hx
    obtain ⟨j, hj⟩ := attained C (C.center i) x
    rw [hj]
    by_cases h : j = i
    · subst j
      rw [at_center, Real.dist_eq, abs_lt]
      have hp := ((peak_spec C i).2.2.1 x).mpr hx
      constructor <;> linarith [((peak_spec C i).2.1 x).2]
    · rw [vanishes C j (fun h' ↦ h (C.sole i j h')), Real.dist_eq, zero_sub, abs_neg,
        abs_of_nonneg ((peak_spec C j).2.1 x).1]
      apply lt_of_le_of_ne ((peak_spec C j).2.1 x).2
      intro he
      have eqc := ((peak_spec C j).2.2.2 x).mp he
      exact h (C.sole j i (eqc ▸ hx)).symm

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

