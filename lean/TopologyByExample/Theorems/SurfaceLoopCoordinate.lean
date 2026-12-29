/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceSmoothAngle
import TopologyByExample.Theorems.SurfaceAngularLift
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A smooth plane coordinate around a level circle

The angular coordinate furnished by a plane homeomorphism is
initially only continuous. Smoothing it on the regular level gives a
map regular there and sending that circle bijectively to the unit circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

private theorem bearing_loop (φ : ℂ ≃ₜ ℂ) : Bearing (loop φ) (ray ∘ φ.symm) := by
  have he (z : ℂ) (hz : z ∈ sphere (0 : ℂ) 1) : ray (φ.symm (φ z)) = (⟨z, hz⟩ : Circle) := by
    rw [φ.symm_apply_apply]
    apply Circle.coe_injective
    simpa only [mem_sphere_zero_iff_norm.mp hz, one_smul] using ray_smul z
  refine ⟨?_, mapsTo_univ _ _, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    refine (continuousAt_ray ?_).comp φ.symm.continuous.continuousAt
    rw [φ.symm_apply_apply]
    exact Circle.coe_ne_zero (⟨z, hz⟩ : Circle)
  · rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ h
    rw [comp_apply, comp_apply, he z hz, he w hw] at h
    exact congrArg φ (congrArg (fun z : Circle ↦ (z : ℂ)) h)
  · intro z _
    exact ⟨φ z, mem_image_of_mem _ z.property, he z z.property⟩

/-- A regular level parametrized by an ambient circle admits a
smooth local coordinate sending it bijectively to the unit circle. -/
theorem Atlas.Level.loop_coordinate {A : Atlas ℂ} {f : ℂ → ℝ} {φ : ℂ ≃ₜ ℂ}
    (h : A.Level f (loop φ)) :
    ∃ F : ℂ → ℂ, BijOn F (loop φ) (sphere 0 1) ∧ ∀ x ∈ loop φ, A.RegularAt F x := by
  obtain ⟨Q, hQ, hs⟩ := h.smooth_angle (isCompact_loop φ) (bearing_loop φ)
  exact ⟨_, hQ.radial_bij h, hs⟩

assert_standard_axioms Atlas.Level.loop_coordinate

end TopologyByExample.FixedPointIndex.Surface
