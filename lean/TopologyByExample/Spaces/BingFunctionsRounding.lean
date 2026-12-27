/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsPatches
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Rounding endomorphism of the finite-range function space

Near a principal evaluation, rounding recovers its exact values on
any prescribed finite coordinate set even after a small perturbation
in the uniform metric.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

open scoped unitInterval

/-- A piecewise linear map of the real line onto the unit interval. -/
def clip (r : ℝ) := min (max (2 * r - 1 / 2) 0) 1

private theorem clip_le (x y : ℝ) : dist (clip x) (clip y) ≤ 2 * dist x y := by
  rw [Real.dist_eq, Real.dist_eq]
  apply (abs_min_sub_min_le_max _ _ _ _).trans
  apply max_le _ (by simp)
  apply (abs_max_sub_max_le_max _ _ _ _).trans
  apply max_le _ (by simp)
  rw [sub_sub_sub_cancel_right, ← mul_sub, abs_mul, abs_of_pos (show (0:ℝ) < 2 by simp)]

/-- Round to zero below one quarter and to one above three quarters. -/
def roundCoord (x : Space A) :=
  ofFun (fun s ↦ clip (coord x s)) (((finite_coord x).image clip).subset
    (by rintro _ ⟨s, rfl⟩; exact ⟨coord x s, mem_range_self _, rfl⟩))

theorem dist_roundCoord (x y : Space A) :
    dist (roundCoord x).val (roundCoord y).val ≤ 2 * dist x.val y.val := by
  apply (BoundedContinuousFunction.dist_le (by positivity)).mpr
  intro i
  exact (clip_le _ _).trans (mul_le_mul_of_nonneg_left
    (BoundedContinuousFunction.dist_coe_le_dist (f := x.val) (g := y.val) i) (by simp))

private theorem exact_coord {a : A} {y : Space A} {s : Set A}
    (h : dist (coord y s) (coord (point a) s) < 1 / 4) :
    coord (roundCoord y) s = coord (point a) s := by
  classical
  change clip (coord y s) = _
  rw [Real.dist_eq, abs_lt] at h
  rw [coord_point] at h ⊢
  unfold clip
  split_ifs at h ⊢
  · exact min_eq_right (le_max_of_le_left (by linarith))
  rw [max_eq_right (by linarith), min_eq_left zero_le_one]

@[simp] theorem roundCoord_point (a : A) : roundCoord (point a) = point a :=
  coord_ext fun _ ↦ exact_coord (by simp)


/-- Perturbations by less than one eighth in the uniform metric
preserve the principal limit after rounding. -/
theorem tendsto_roundCoord {Y : Type*} {l : Filter Y} {f g : Y → Space A} {a : A}
    (hf : Tendsto f l (𝓝 (point a))) (hg : ∀ y, dist (g y).val (f y).val < 1 / 8) :
    Tendsto (fun y ↦ roundCoord (g y)) l (𝓝 (point a)) := by
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨F, e, he, hU⟩ := exists_tube hu
  have hn : ∀ᶠ z in l, f z ∈ tube (point a) F (1 / 8) :=
    hf.eventually ((isOpen_tube _ _ _).eventually_mem (mem_tube _ _ (by positivity)))
  filter_upwards [hn] with z hz
  apply hU
  intro s hs
  have h₁ : dist (coord (g z) s) (coord (f z) s) < 1 / 8 :=
    (BoundedContinuousFunction.dist_coe_le_dist (f := (g z).val) (g := (f z).val)
      ⟨s⟩).trans_lt (hg z)
  have h₂ : dist (coord (g z) s) (coord (point a) s) < 1 / 4 :=
    (dist_triangle _ (coord (f z) s) _).trans_lt (by linarith [hz s hs])
  simpa only [exact_coord h₂, dist_self] using he

theorem continuousAt_roundCoord_val {x : Space A} (hx : x ∉ range point) :
    ContinuousAt (fun y ↦ (roundCoord y).val) x := by
  apply tendsto_iff_dist_tendsto_zero.mpr
  have ht := (tendsto_iff_dist_tendsto_zero.mp (continuousAt_val hx)).const_mul 2
  rw [mul_zero] at ht
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun _ ↦ dist_roundCoord _ _) ht

/-- Coordinatewise rounding. -/
def rounding : C(Space A, Space A) where
  toFun := roundCoord
  continuous_toFun := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ range point
    · obtain ⟨a, rfl⟩ := hx
      rw [ContinuousAt, roundCoord_point]
      exact tendsto_roundCoord tendsto_id (fun _ ↦ by simp)
    exact continuousAt_of_val (continuousAt_roundCoord_val hx)

/-- Rounding is homotopic to the identity. -/
theorem homotopic_rounding : (ContinuousMap.id (Space A)).Homotopic rounding := by
  refine ⟨{ toFun := fun z ↦ segment z.1 z.2 (roundCoord z.2)
            continuous_toFun := ?_
            map_zero_left := fun x ↦ segment_zero _ _
            map_one_left := fun x ↦ segment_one _ _ }⟩
  apply continuous_iff_continuousAt.mpr
  intro z
  refine continuousAt_segment continuous_fst.continuousAt continuous_snd.continuousAt
    (rounding.continuous.comp continuous_snd).continuousAt ?_
  by_cases hx : z.2 ∈ range point
  · obtain ⟨a, ha⟩ := hx
    exact Or.inl ⟨⟨a, ha⟩, by rw [← ha, roundCoord_point]⟩
  exact Or.inr ⟨(continuousAt_val hx).comp continuous_snd.continuousAt,
    (continuousAt_roundCoord_val hx).comp continuous_snd.continuousAt⟩

end TopologyByExample.BingFunctions
