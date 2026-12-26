/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.BallPair
import TopologyByExample.Theorems.Banach.SeparableFactor
import TopologyByExample.Theorems.Banach.Sequence.Slices
import Mathlib.Analysis.Normed.Module.Ball.RadialEquiv
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Matching concentric spheres and deleting a point

Any two homeomorphic infinite-dimensional Banach spaces are related
by a positively homogeneous norm-preserving homeomorphism. The unit
spheres determine the full radial extension. Also, deleting a point
from any infinite-dimensional Banach space preserves its homeomorphism
type, by polar coordinates and absorption of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The extension of a homeomorphism of spheres preserves all nonnegative scalings. -/
theorem homeomorphOfSphere_smul (e : sphere (0 : E) 1 ≃ₜ sphere (0 : F) 1)
    {r : ℝ} (hr : 0 ≤ r) (x : E) :
    homeomorphOfSphere e (r • x) = r • homeomorphOfSphere e x := by
  change sphereExtension e (r • x) = r • sphereExtension e x
  by_cases hx : x = 0
  · simp [hx, sphereExtension]
  rcases hr.eq_or_lt with h | h
  · simp [← h, sphereExtension]
  have hu := smul_ne_zero h.ne' hx
  have hd : unitDirection (r • x) hu = unitDirection x hx :=
    Subtype.ext (normalize_smul_of_pos h _)
  rw [sphereExtension, sphereExtension, dite_eq_left hu, dite_eq_left hx, hd,
    norm_smul, Real.norm_of_nonneg hr, mul_smul]

/-- Unit spheres are homeomorphic exactly when the ambient spaces are
related by a norm-preserving homeomorphism. -/
theorem sphere_homeomorph_iff_normPreserving :
    Nonempty (↥(sphere (0 : E) 1) ≃ₜ ↥(sphere (0 : F) 1)) ↔
      ∃ e : E ≃ₜ F, ∀ x, ‖e x‖ = ‖x‖ := by
  constructor
  · rintro ⟨e⟩
    exact ⟨_, norm_homeomorphOfSphere e⟩
  rintro ⟨e, he⟩
  exact ⟨sphereOfNorm e he 1⟩

variable [CompleteSpace E] [CompleteSpace F]

/-- Homeomorphic infinite-dimensional Banach spaces admit a positively
homogeneous norm-preserving homeomorphism. -/
theorem exists_normPreserving_of_homeomorph (hi : ¬ FiniteDimensional ℝ E)
    (hj : ¬ FiniteDimensional ℝ F) (e : E ≃ₜ F) :
    ∃ f : E ≃ₜ F, (∀ x, ‖f x‖ = ‖x‖) ∧
      ∀ r : ℝ, 0 ≤ r → ∀ x : E, f (r • x) = r • f x := by
  let a := (banach_sphere_homeomorph hi 0 zero_lt_one).some
  let b := (banach_sphere_homeomorph hj 0 zero_lt_one).some
  let d := (a.trans e).trans b.symm
  exact ⟨_, norm_homeomorphOfSphere d, fun _ hr ↦ homeomorphOfSphere_smul d hr⟩

/-- The complement of any singleton in an infinite-dimensional real Banach
space is homeomorphic to the ambient space. -/
theorem banach_punctured_homeomorph (hi : ¬ FiniteDimensional ℝ E) (x : E) :
    Nonempty (↥({x}ᶜ : Set E) ≃ₜ E) := by
  let a : ↥({x}ᶜ : Set E) ≃ₜ ↥({0}ᶜ : Set E) :=
    (Homeomorph.subRight x).subtype fun y ↦ by
      change y ≠ x ↔ y - x ≠ 0
      exact sub_ne_zero.symm
  let b := (banach_sphere_homeomorph hi 0 zero_lt_one).some
  exact ⟨((a.trans (homeomorphUnitSphereProd E)).trans
    (b.prodCongr Real.expOrderIso.toHomeomorph.symm)).trans
    (homeomorph_prod_separable hi).some⟩

end TopologyByExample.Banach
