/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A complete tree with countably many branches at a dense set of points

An edge is indexed by the reversed list of the choices leading to it. A child
edge starts at the rational position in its label, and the natural number
distinguishes children with the same starting point. Edges at depth (n) have
length (2^{-n}). Each edge has its own coordinate in the space of bounded
real sequences with the supremum norm. We take the closure of all these segments.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

/-- The attachment position and sibling index of an outgoing edge. -/
abbrev Label := ({r : ℚ // 0 < r ∧ r < 1} × ℕ)

/-- A finite address, with its most recent branch choice first. -/
abbrev Word := List Label

/-- The ambient space of bounded edge coordinates. -/
abbrev E := lp (fun _ : Word ↦ ℝ) ⊤

/-- Attachment coordinate along the parent in units of the parent's length. -/
def attach (k : Label) : ℝ := k.1.val

theorem attach_pos (k : Label) : 0 < attach k := by unfold attach; exact_mod_cast k.1.property.1

theorem attach_lt_one (k : Label) : attach k < 1 := by unfold attach; exact_mod_cast k.1.property.2

/-- Maximum length of an edge at this address. -/
def scale (w : Word) : ℝ := (1 / 2 : ℝ) ^ w.length

theorem scale_pos (w : Word) : 0 < scale w := by unfold scale; positivity

theorem scale_le_one (w : Word) : scale w ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem scale_anti {u v : Word} (h : u.length ≤ v.length) : scale v ≤ scale u :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

/-- Edge coordinate axis in the ambient supremum norm. -/
def axis (w : Word) (s : ℝ) : E := lp.single ⊤ w s

@[simp] theorem axis_self (w : Word) (s : ℝ) : axis w s w = s := lp.single_apply_self ..

theorem axis_other (w : Word) (s : ℝ) {j : Word} (h : j ≠ w) : axis w s j = 0 :=
  lp.single_apply_ne (E := fun _ : Word ↦ ℝ) ⊤ w s h

/-- Initial point of an edge. -/
def base : Word → E
  | [] => 0
  | k :: w => base w + axis w (scale w * attach k)

/-- The normalized affine parametrization of an edge. -/
def edge (w : Word) (s : ℝ) : E := base w + axis w (scale w * s)

@[simp] theorem edge_zero (w : Word) : edge w 0 = base w := by simp [edge, axis]

@[simp] theorem base_cons (k : Label) (w : Word) : base (k :: w) = edge w (attach k) := rfl

theorem base_coord_zero {j w : Word} (h : w.length ≤ j.length) : base w j = 0 := by
  induction w with
  | nil => rfl
  | cons k w ih =>
    change base w j + axis w (scale w * attach k) j = 0
    have hj : j ≠ w := fun he ↦ by subst j; simp at h
    rw [ih (by simpa using (Nat.le_of_succ_le h)), axis_other _ _ hj, add_zero]

@[simp] theorem edge_self (w : Word) (s : ℝ) : edge w s w = scale w * s := by
  change base w w + axis w _ w = _
  rw [base_coord_zero le_rfl, axis_self, zero_add]

theorem edge_other (w : Word) (s : ℝ) {j : Word} (hj : j ≠ w) : edge w s j = base w j := by
  change base w j + axis w _ j = _; rw [axis_other _ _ hj, add_zero]

theorem edge_coord_zero {j w : Word} (s : ℝ) (h : w.length ≤ j.length) (hj : j ≠ w) :
    edge w s j = 0 := (edge_other _ _ hj).trans (base_coord_zero h)

theorem coordinate_continuous (j : Word) : Continuous (fun x : E ↦ x j) :=
  (lp.evalCLM ℝ (fun _ : Word ↦ ℝ) ⊤ j).continuous

theorem continuous_edge (w : Word) : Continuous (edge w) :=
  continuous_const.add ((lp.isometry_single (E := fun _ : Word ↦ ℝ) (p := ⊤) w).continuous.comp
    (continuous_const.mul continuous_id))

theorem edge_dist (w : Word) (s t : ℝ) : dist (edge w s) (edge w t) = scale w * |s - t| := by
  rw [edge, edge, dist_add_left, show dist (axis w (scale w * s)) (axis w (scale w * t)) =
    dist (scale w * s) (scale w * t) from (lp.isometry_single (p := ⊤) w).dist_eq _ _]
  rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (scale_pos _)]

theorem edge_coord_bounds (w j : Word) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    edge w t j ∈ Icc (0 : ℝ) (scale j) := by
  by_cases hj : j = w
  · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le ht.1,
      mul_le_of_le_one_right (scale_pos _).le ht.2⟩
  · induction w generalizing t with
    | nil => rw [edge_other _ _ hj]; exact ⟨le_rfl, (scale_pos _).le⟩
    | cons k w ih =>
      rw [edge_other _ _ hj, base_cons]
      by_cases he : j = w
      · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le (attach_pos _).le,
          mul_le_of_le_one_right (scale_pos _).le (attach_lt_one _).le⟩
      · exact ih ⟨(attach_pos _).le, (attach_lt_one _).le⟩ he

/-- Whenever an edge coordinate is nonzero, it determines every coordinate up
to that depth. -/
theorem edge_low_match (v w j : Word) (t : ℝ) (hw : edge v t w ≠ 0)
    (hj : j.length ≤ w.length) :
    edge v t j = edge w (edge v t w / scale w) j := by
  induction v generalizing t with
  | nil =>
    by_cases he : w = []
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    · exact (hw (edge_coord_zero _ (Nat.zero_le _) he)).elim
  | cons k u ih =>
    by_cases he : w = k :: u
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    have hlen : w.length < (k :: u).length :=
      lt_of_not_ge fun h ↦ hw (edge_coord_zero _ h he)
    have hjne : j ≠ k :: u := fun hh ↦ by subst j; omega
    rw [edge_other _ _ he, base_cons] at hw
    rw [edge_other _ _ hjne, edge_other _ _ he, base_cons]
    exact ih (attach k) hw

/-- Points on the finite edges. -/
def skeleton : Set E := ⋃ w : Word, range (fun t : unitInterval ↦ edge w t)

/-- The completed tree. -/
abbrev Space := ↥(closure skeleton)

instance : CompleteSpace Space := isClosed_closure.isComplete.completeSpace_coe

theorem skeleton_separable : IsSeparable skeleton :=
  IsSeparable.iUnion fun w ↦ isSeparable_range ((continuous_edge w).comp continuous_subtypeVal)

instance : SeparableSpace Space := skeleton_separable.closure.separableSpace

/-- A point on a finite edge, as a point of the completed tree. -/
def point (w : Word) (t : unitInterval) : Space :=
  ⟨edge w t, subset_closure (mem_iUnion.2 ⟨w, mem_range_self t⟩)⟩

theorem continuous_point (w : Word) : Continuous (point w) :=
  ((continuous_edge w).comp continuous_subtypeVal).subtype_mk _

theorem bounds (x : Space) (j : Word) : x.val j ∈ Icc (0 : ℝ) (scale j) := by
  refine closure_minimal ?_ (isClosed_Icc.preimage (coordinate_continuous j)) x.property
  rintro z hz
  obtain ⟨w, t, rfl⟩ := mem_iUnion.1 hz
  exact edge_coord_bounds w j t.property

theorem low_match (x : Space) {w j : Word} (hw : x.val w ≠ 0) (hj : j.length ≤ w.length) :
    x.val j = edge w (x.val w / scale w) j := by
  let K : Set E := {y | y w = 0} ∪ {y | y j = edge w (y w / scale w) j}
  have hC : IsClosed K := (isClosed_eq (coordinate_continuous w) continuous_const).union
    (isClosed_eq (coordinate_continuous j) ((coordinate_continuous j).comp
      ((continuous_edge w).comp ((coordinate_continuous w).div_const _))))
  apply (show x.val ∈ K from closure_minimal ?_ hC x.property).resolve_left hw
  rintro z hz
  obtain ⟨v, t, rfl⟩ := mem_iUnion.1 hz
  exact (eq_or_ne (edge v t w) 0).imp_right fun h ↦ edge_low_match v w j _ h hj

/-- A positive child coordinate pins the parent at its attachment point. -/
theorem parent_eq (x : Space) {k : Label} {w : Word} (h : x.val (k :: w) ≠ 0) :
    x.val w = scale w * attach k := by
  have he := low_match (j := w) x h (by simp)
  rwa [edge_other _ _ (by simp), base_cons, edge_self] at he

end TopologyByExample.OpenProblems.Solutions.BranchingTree
