/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
public import TopologyByExample.Theorems.PlaneTopology.FrontierImage
public import TopologyByExample.Theorems.PlaneTopology.FrontierProper
public import TopologyByExample.Theorems.PlaneTopology.FrontierRadial
public import TauCetiPlane.Analysis.Complex.Conformal.ImageSimplyConnected
import TauCetiPlane.Topology.JordanCurve.Basic
import TauCetiPlane.Analysis.Normed.Module.Ball.Exterior
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Boundary values of conformal parametrisations

A continuous extension of an exterior conformal map fixing infinity takes
the unit circle onto the frontier of its image. In particular the frontier
is locally connected, and the same is true of the omitted compactum.
We also record the corresponding fact for the open disc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti

namespace TopologyByExample

/-- Every sufficiently large point belongs to the open exterior. -/
theorem setOf_one_lt_norm_mem_cobounded {E : Type*} [NormedAddCommGroup E] :
    {z : E | 1 < ‖z‖} ∈ cobounded E := by
  rw [setOf_one_lt_norm_eq_compl_closedBall]
  exact isBounded_def.mp isBounded_closedBall

/-- The exterior of the complex unit disc is preconnected. -/
theorem isPreconnected_complex_exterior : IsPreconnected {z : ℂ | 1 < ‖z‖} := by
  rw [setOf_one_lt_norm_eq_compl_closedBall]
  exact (isPathConnected_compl_closedBall
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) _ _).isConnected.isPreconnected

variable {φ F : ℂ → ℂ}

/-- An exterior conformal map fixing infinity takes the unit circle onto
the boundary of the image whenever it extends continuously. -/
theorem image_sphere_eq_frontier_image_of_continuousOn_exterior
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (he : EqOn F φ {z | 1 < ‖z‖}) :
    F '' sphere 0 1 = frontier (φ '' {z | 1 < ‖z‖}) := by
  have ho : IsOpen {z : ℂ | 1 < ‖z‖} := isOpen_lt continuous_const continuous_norm
  have htF : Tendsto F (cobounded ℂ) (cobounded ℂ) :=
    ht.congr' (he.symm.eventuallyEq_of_mem setOf_one_lt_norm_mem_cobounded)
  rw [← closure_setOf_one_lt_norm] at hc
  rw [← frontier_setOf_one_lt_norm]
  exact image_frontier_eq_of_isClosed_image_closure ho hi
    (fun _ hs hv ↦ isOpen_image_of_differentiableOn_of_injOn hv (hd.mono hs) (hi.mono hs))
    hc he (isClosed_image_of_tendsto_cobounded isClosed_closure hc htF)

/-- A continuous exterior extension implies local connectedness of the
boundary because the boundary is a continuous image of the unit circle. -/
theorem locallyConnectedSpace_frontier_image_of_continuousOn_exterior
    (hd : DifferentiableOn ℂ φ {z | 1 < ‖z‖}) (hi : InjOn φ {z | 1 < ‖z‖})
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (he : EqOn F φ {z | 1 < ‖z‖}) :
    LocallyConnectedSpace (frontier (φ '' {z | 1 < ‖z‖})) := by
  rw [← image_sphere_eq_frontier_image_of_continuousOn_exterior hd hi ht hc he]
  exact locallyConnectedSpace_image_of_isCompact (isCompact_sphere _ _)
    (hc.mono fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge)

/-- A conformal parametrisation of a bounded disc image which extends
continuously to the unit circle maps the circle onto the image boundary. -/
theorem image_sphere_eq_frontier_image_of_continuousOn_closedBall
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1))
    (hc : ContinuousOn F (closedBall 0 1)) (he : EqOn F φ (ball 0 1)) :
    F '' sphere 0 1 = frontier (φ '' ball 0 1) := by
  rw [← closure_ball _ one_ne_zero] at hc
  rw [← frontier_ball _ one_ne_zero]
  exact image_frontier_eq_of_isClosed_image_closure isOpen_ball hi
    (fun _ hs hv ↦ isOpen_image_of_differentiableOn_of_injOn hv (hd.mono hs) (hi.mono hs))
    hc he (isBounded_ball.isCompact_closure.image_of_continuousOn hc).isClosed

/-- The frontier of a disc image is locally connected whenever the
conformal parametrisation extends to the circle. -/
theorem locallyConnectedSpace_frontier_image_of_continuousOn_closedBall
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1))
    (hc : ContinuousOn F (closedBall 0 1)) (he : EqOn F φ (ball 0 1)) :
    LocallyConnectedSpace (frontier (φ '' ball 0 1)) := by
  rw [← image_sphere_eq_frontier_image_of_continuousOn_closedBall hd hi hc he]
  exact locallyConnectedSpace_image_of_isCompact (isCompact_sphere _ _)
    (hc.mono sphere_subset_closedBall)

end TopologyByExample
