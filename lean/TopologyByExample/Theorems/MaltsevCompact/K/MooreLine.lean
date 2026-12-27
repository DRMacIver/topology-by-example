/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreTest
import Mathlib.Tactic.Ring

/-!
# A clutching line on the Moore space

In cylinder coordinates the line has a unit section which is constant
at the bottom. At the top the frame carries the standard character,
whereas the line itself is fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

open ContinuousLinearMap

/-- The unit frame, with a scalar argument. -/
def frame (r : I) (z : Circle) : ℂ →L[ℂ] (ℂ × ℂ) :=
  (rad r • (1 : ℂ →L[ℂ] ℂ)).prod ((((r : ℝ) : ℂ) * (z : ℂ)) • (1 : ℂ →L[ℂ] ℂ))

/-- Dual frame. -/
def dual (r : I) (z : Circle) : (ℂ × ℂ) →L[ℂ] ℂ :=
  rad r • fst ℂ ℂ ℂ + (((r : ℝ) : ℂ) * ((z⁻¹ : Circle) : ℂ)) • snd ℂ ℂ ℂ

theorem frame_apply (r : I) (z : Circle) (u : ℂ) :
    frame r z u = (rad r * u, ((r : ℝ) : ℂ) * (z : ℂ) * u) := rfl

theorem dual_apply (r : I) (z : Circle) (v : ℂ × ℂ) :
    dual r z v = rad r * v.1 + ((r : ℝ) : ℂ) * ((z⁻¹ : Circle) : ℂ) * v.2 := rfl

theorem continuous_frame : Continuous (uncurry frame) := by
  apply continuous_clm_apply.mpr
  intro v
  simp only [uncurry, frame_apply]
  exact ((rad_cont.comp continuous_fst).mul continuous_const).prodMk (by fun_prop)

theorem continuous_dual : Continuous (uncurry dual) := by
  apply continuous_clm_apply.mpr
  intro v
  simp only [uncurry, dual_apply]
  exact ((rad_cont.comp continuous_fst).mul continuous_const).add (by fun_prop)

theorem dual_frame (r : I) (z : Circle) (u : ℂ) : dual r z (frame r z u) = u := by
  have h : ((z⁻¹ : Circle) : ℂ) * (z : ℂ) = 1 := by rw [← Circle.coe_mul, inv_mul_cancel]; rfl
  rw [dual_apply, frame_apply]
  calc
    _ = (((r : ℝ) : ℂ) ^ 2 * (((z⁻¹ : Circle) : ℂ) * (z : ℂ)) + rad r ^ 2) * u := by
      dsimp
      ring
    _ = _ := by rw [h, mul_one, rad_sq, one_mul]

theorem frame_zero (z : Circle) (u : ℂ) : frame 0 z u = (u, 0) := by
  simp [frame_apply, rad]

theorem frame_one (z : Circle) (u : ℂ) : frame 1 z u = (0, (z : ℂ) * u) := by
  simp [frame_apply, rad]

theorem line_zero (z : Circle) (v : ℂ × ℂ) : frame 0 z (dual 0 z v) = (v.1, 0) := by
  simp [frame_zero, dual_apply, rad]

theorem line_one (z : Circle) (v : ℂ × ℂ) : frame 1 z (dual 1 z v) = (0, v.2) := by
  rw [frame_one, dual_apply]
  simp [rad]

/-- The parameter space with one point. -/
abbrev pt (G : Type) [Group G] : Base G := Base.trivial G Unit

/-- The ambient two-dimensional trivial representation. -/
abbrev plane (G : Type) [Group G] := (Rep.one G).add (Rep.one G)

/-- Orthogonal projection to the line on the cylinder. -/
def onDisk (G : Type) [Group G] :
    Projector ((pt G).prod (Base.trivial G (I × Circle))) (plane G) where
  p p := (frame p.2.1 p.2.2).comp (dual p.2.1 p.2.2)
  cont := (continuous_frame.comp continuous_snd).clm_comp (continuous_dual.comp continuous_snd)
  idem p v := by simp only [ContinuousLinearMap.comp_apply, dual_frame]
  equiv _ _ _ := rfl

theorem line_exists (G : Type) [Group G] :
    ∃ P : Projector ((pt G).prod (base G)) (plane G),
      ∀ x r z, P.p (x, point r z) = (frame r z).comp (dual r z) := by
  refine descend (onDisk G) (fun x z w ↦ ContinuousLinearMap.ext fun v ↦ ?_)
    (fun x d z ↦ ContinuousLinearMap.ext fun v ↦ ?_)
  · exact (line_zero z v).trans (line_zero w v).symm
  · exact (line_one _ v).trans (line_one z v).symm

/-- The descended line. -/
def line (G : Type) [Group G] : Projector ((pt G).prod (base G)) (plane G) :=
  (line_exists G).choose

variable {G : Type} [Group G]

theorem line_apply (x : pt G) (r : I) (z : Circle) (v : ℂ × ℂ) :
    (line G).p (x, point r z) v = frame r z (dual r z v) := by
  rw [line, (line_exists G).choose_spec]
  rfl

theorem line_frame (x : pt G) (r : I) (z : Circle) (u : ℂ) :
    (line G).p (x, point r z) (frame r z u) = frame r z u := by
  rw [line_apply, dual_frame]

/-- Subtract one trivial line. -/
def reduced (G : Type) [Group G] : K₀ ((pt G).prod (base G)) :=
  k (line G).bundle - k (Bundle.full _ (Rep.one G))

theorem reduced_start (G : Type) [Group G] : pull (start (pt G)) (reduced G) = 0 := by
  rw [reduced, map_sub, pull_k, pull_k]
  apply sub_eq_zero.mpr
  apply Bundle.Iso.eq
  let E := (line G).bundle.pull (start (pt G))
  let F := Bundle.full (pt G) (Rep.one G)
  let f : E.Arrow F :=
    ⟨fun _ ↦ dual 0 1, continuous_const, fun _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
  let g : F.Arrow E :=
    ⟨fun _ ↦ frame 0 1, continuous_const, fun x v _ ↦ line_frame x 0 1 v, fun _ _ _ _ ↦ rfl⟩
  exact ⟨f, g, fun x v h ↦ (line_apply x 0 1 v).symm.trans h, fun x v _ ↦ dual_frame 0 1 v⟩

end Moore

end TopologyByExample.MaltsevCompact.K
