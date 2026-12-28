/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLocalTopology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDendrites
public import TopologyByExample.Theorems.PlaneTopology.SmallJordanDomains
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticDomains
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.BackwardComponents
import TopologyByExample.Theorems.PlaneTopology.PlanarRetractComponents

/-!
# Where the bounded Fatou components accumulate

For a quadratic polynomial with more than one bounded Fatou
component, infinitely many meet each neighbourhood of each Julia
point. If the Julia set is locally connected, infinitely many of
their entire closed discs lie in each such neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- In the case of disconnected interior, every Julia point is
approached by infinitely many different bounded Fatou components. -/
theorem infinite_fatou_components_near
    (hc : ¬IsPreconnected (interior (filledJuliaSet c))) (hz : z ∈ juliaSet c)
    {U : Set ℂ} (hu : U ∈ 𝓝 z) :
    (connectedComponentIn (interior (filledJuliaSet c)) ''
      (interior (filledJuliaSet c) ∩ U)).Infinite := by
  have h₀ : c ≠ 0 := by
    rintro rfl
    rw [filledJuliaSet_zero, interior_closedBall _ one_ne_zero] at hc
    exact hc (convex_ball (0 : ℂ) 1).isPreconnected
  have hi : (connectedComponentIn (interior (filledJuliaSet c)) ''
      interior (filledJuliaSet c)).Infinite := by
    rw [Set.Infinite, finite_image_connectedComponentIn_iff,
      finite_connectedComponents_interior_filledJuliaSet_iff]
    exact hc
  refine infinite_components_near_of_backwardSaturation (continuous_quadraticMap c)
    (isOpenMap_quadraticMap c) (Set.ext fun _ ↦ quadraticMap_mem_interior_filledJuliaSet_iff)
    (isCompact_filledJuliaSet c) interior_subset hi (fun y _ ↦ ?_) hu
  exact frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isClosed
    (nontrivial_backwardSaturation_singleton_iff.mpr (Or.inl h₀)) hz

variable [LocallyConnectedSpace (juliaSet c)]

/-- A locally connected quadratic Julia set has only finitely many
bounded complementary domains above any positive diameter scale. -/
theorem finite_large_fatou_components {ε : ℝ} (he : 0 < ε) :
    {V ∈ connectedComponentIn (interior (filledJuliaSet c)) '' interior (filledJuliaSet c) |
      ε ≤ diam V}.Finite := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact finite_large_interior_components (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace.isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected he

/-- In the locally connected case, infinitely many entire closed
Fatou components fit in each neighbourhood of each Julia point. -/
theorem infinite_fatou_closures_near
    (hc : ¬IsPreconnected (interior (filledJuliaSet c))) (hz : z ∈ juliaSet c)
    {U : Set ℂ} (hu : U ∈ 𝓝 z) :
    {V ∈ connectedComponentIn (interior (filledJuliaSet c)) '' interior (filledJuliaSet c) |
      closure V ⊆ U}.Infinite := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact infinite_closures_interior_components_of_frequently (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace.isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected
    (fun _ h ↦ infinite_fatou_components_near hc hz h) hu

end TopologyByExample
