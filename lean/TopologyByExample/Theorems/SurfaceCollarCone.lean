/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCollarSide
import all TopologyByExample.Theorems.SurfaceAngularLift
import Mathlib.Topology.Piecewise

/-!
# Filling the inside of a collar by a cone

Extend the boundary map radially. The cone takes the closed disc
to itself, while the exterior part of the collar stays strictly
outside. The two definitions patch to a continuous injection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

namespace CollarMap

variable {r : ℝ} {g : ℂ → ℂ}

theorem cone (h : CollarMap r g) (hr : 1 < r) :
    ∃ C : ℂ → ℂ, Continuous C ∧ Injective C ∧ (∀ z, ‖C z‖ = ‖z‖) ∧
      EqOn C g (sphere 0 1) := by
  let q := fun z : Circle ↦ (⟨g z, h.bij.mapsTo z.property⟩ : Circle)
  have hc : Continuous q := by
    apply continuous_induced_rng.mpr
    exact h.cont.comp_continuous continuous_subtypeVal
      (fun z ↦ sphere_subset_collar hr z.property)
  have hb : Bijective q := by
    constructor
    · intro z w he
      exact Circle.coe_injective (h.bij.injOn z.property w.property
        (congrArg (fun u : Circle ↦ (u : ℂ)) he))
    intro z
    obtain ⟨w, hw, he⟩ := h.bij.surjOn z.property
    exact ⟨⟨w, hw⟩, Circle.coe_injective he⟩
  let F := fun _ : ℝ ↦ q
  refine ⟨radialLift F, continuous_radialLift (hc.comp continuous_snd),
    (bijective_radialLift fun _ ↦ hb).injective, norm_radialLift _, ?_⟩
  intro z hz
  have he : (ray z : ℂ) = z := by
    simpa only [mem_sphere_zero_iff_norm.mp hz, one_smul] using ray_smul z
  change ‖z‖ • (q (ray z) : ℂ) = g z
  rw [mem_sphere_zero_iff_norm.mp hz, one_smul]
  exact congrArg g he

theorem fill (h : CollarMap r g) (hr : 1 < r) :
    ∃ H : ℂ → ℂ, ContinuousOn H (ball 0 r) ∧ InjOn H (ball 0 r) ∧ EqOn H g (outside r) := by
  classical
  obtain ⟨C, hc, hi, hn, he⟩ := h.cone hr
  let H := fun z ↦ if z ∈ closedBall (0 : ℂ) 1 then C z else g z
  have ho {z : ℂ} (hz : z ∈ ball (0 : ℂ) r) (hn : z ∉ closedBall (0 : ℂ) 1) :
      z ∈ outside r :=
    ⟨lt_of_not_ge (mt mem_closedBall_zero_iff.mpr hn), mem_ball_zero_iff.mp hz⟩
  have hne (x y : ℂ) (hx : x ∈ closedBall (0 : ℂ) 1) (hy : y ∈ outside r) : C x ≠ g y :=
    fun hxy ↦ (h.outer y hy).not_ge
      (by rw [← hxy, hn]; exact mem_closedBall_zero_iff.mp hx)
  refine ⟨H, ?_, ?_, fun z hz ↦ ite_eq_right (fun hh ↦ hz.1.not_ge
    (mem_closedBall_zero_iff.mp hh))⟩
  · refine ContinuousOn.if (fun z hz ↦ he (frontier_closedBall_subset_sphere hz.2))
      hc.continuousOn (h.cont.mono ?_)
    have hs : closure {z : ℂ | z ∉ closedBall (0 : ℂ) 1} ⊆ {z : ℂ | 1 ≤ ‖z‖} :=
      closure_minimal (fun _ hz ↦ (lt_of_not_ge (mt mem_closedBall_zero_iff.mpr hz)).le)
        (isClosed_le continuous_const continuous_norm)
    exact fun z hz ↦ ⟨hs hz.2, mem_ball_zero_iff.mp hz.1⟩
  intro x hx y hy hxy
  unfold H at hxy
  split_ifs at hxy with hx' hy' hy'
  · exact hi hxy
  · exact (hne x y hx' (ho hy hy') hxy).elim
  · exact (hne y x hy' (ho hx hx') hxy.symm).elim
  exact h.inj (outside_subset r (ho hx hx')) (outside_subset r (ho hy hy')) hxy

end CollarMap

end TopologyByExample.FixedPointIndex.Surface
