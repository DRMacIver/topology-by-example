/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCutPoint
import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
import TopologyByExample.Theorems.PlaneTopology.FrontierDisc
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The Carathéodory theorem for Jordan domains

A holomorphic bijection from the unit disc onto a bounded Jordan
domain extends to a continuous bijection of the closures. The boundary
criterion via cut points supplies injectivity on the circle, since
removing one point from a Jordan curve cannot disconnect it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Metric Set TauCeti Topology

namespace TopologyByExample

variable {U : Set ℂ} {φ : ℂ → ℂ}

/-- A conformal parametrisation of a Jordan domain which extends
continuously has a bijective boundary correspondence. -/
theorem bijOn_sphere_of_isJordanCurve_frontier
    (hu : IsOpen U) (hj : IsJordanCurve (frontier U))
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hb : BijOn φ (ball 0 1) U)
    (hc : ContinuousOn φ (closedBall 0 1)) : BijOn φ (sphere 0 1) (frontier U) := by
  have he := image_sphere_eq_frontier_image_of_continuousOn_closedBall
    hd hb.injOn hc (fun _ _ ↦ rfl)
  rw [hb.image_eq] at he
  have hi : InjOn φ (sphere 0 1) := by
    intro z hz w hw hw'
    have hm : φ w ∈ frontier Uᶜ := by
      rw [frontier_compl, ← he]
      exact mem_image_of_mem _ hw
    have hsub := singleton_subset_iff.mpr (hu.isClosed_compl.frontier_subset hm)
    have hconn := isPreconnected_sdiff_of_isPreconnected_frontier_sdiff
      hu.isClosed_compl hsub (isConnected_compl_singleton_of_one_lt_rank
        (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) (φ w)).isPreconnected
      (by
        rw [frontier_compl]
        exact (hj.isPathConnected_sdiff_singleton _).isConnected.isPreconnected)
    exact ((isPreconnected_sdiff_singleton_iff_existsUnique_disc_value zero_lt_one hc hd
      (by rwa [compl_compl]) hm).mp hconn).unique ⟨hz, hw'⟩ ⟨hw, rfl⟩
  exact he ▸ hi.bijOn_image

/-- The Riemann map of a bounded Jordan domain extends to a continuous
bijection of the closed disc onto the closure, taking the unit circle
bijectively onto the frontier. -/
theorem exists_continuousOn_closedBall_bijOn_of_isJordanCurve
    (hu : IsOpen U) (hb : IsBounded U) (hj : IsJordanCurve (frontier U))
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : BijOn φ (ball 0 1) U) :
    ∃ F : ℂ → ℂ, ContinuousOn F (closedBall 0 1) ∧ EqOn F φ (ball 0 1) ∧
      BijOn F (sphere 0 1) (frontier U) ∧ BijOn F (closedBall 0 1) (closure U) := by
  have : LocallyConnectedSpace ↥((φ '' ball 0 1)ᶜ) := by
    rw [hi.image_eq]
    have : LocallyConnectedSpace (frontier Uᶜ) := by
      rw [frontier_compl]
      exact hj.locallyConnectedSpace
    exact locallyConnectedSpace_of_frontier hu.isClosed_compl
  obtain ⟨F, hc, he, -⟩ := exists_continuousOn_closedBall_eqOn_of_locallyConnectedSpace_compl
    hd hi.injOn (by rwa [hi.image_eq])
  have h₁ := hi.congr he.symm
  have h₂ := bijOn_sphere_of_isJordanCurve_frontier hu hj (hd.congr he) h₁ hc
  refine ⟨F, hc, he, h₂, ?_⟩
  rw [← ball_union_sphere, closure_eq_self_union_frontier]
  refine h₁.union h₂ ((injOn_union sphere_disjoint_ball.symm).mpr
    ⟨h₁.injOn, h₂.injOn, fun x hx y hy heq ↦ ?_⟩)
  exact disjoint_left.mp (disjoint_frontier_iff_isOpen.mpr hu)
    (h₂.mapsTo hy) (heq ▸ h₁.mapsTo hx)

end TopologyByExample
