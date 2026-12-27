/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDendrites
public import TopologyByExample.Theorems.PlaneTopology.PlanarCuts
public import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TauCetiPlane.Analysis.Complex.PlaneSeparation.JordanCurve

/-!
# Cut points and discs for quadratic maps

A quadratic Julia set and its filled set have the same cut points
when connected. In the locally connected case the absence of a cut
point gives simultaneous plane coordinates for the two sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Metric TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- A Jordan Julia set bounds a nonempty open subset of the filled set. -/
theorem interior_filledJuliaSet_nonempty_of_isJordanCurve (hj : IsJordanCurve (juliaSet c)) :
    (interior (filledJuliaSet c)).Nonempty := by
  by_contra! hn
  have h : juliaSet c = filledJuliaSet c := by
    rw [juliaSet, (isCompact_filledJuliaSet c).isClosed.frontier_eq, hn, sdiff_empty]
  rw [h] at hj
  exact hj.not_isPreconnected_compl (isConnected_compl_filledJuliaSet c).isPreconnected

/-- A single homeomorphism of the plane carries the unit circle and
closed unit disc to the Julia set and the filled Julia set. -/
theorem simultaneous_homeomorph_of_isJordanCurve_juliaSet (hj : IsJordanCurve (juliaSet c)) :
    ∃ e : ℂ ≃ₜ ℂ, e '' sphere 0 1 = juliaSet c ∧ e '' closedBall 0 1 = filledJuliaSet c := by
  obtain ⟨x, hx⟩ := interior_filledJuliaSet_nonempty_of_isJordanCurve hj
  obtain ⟨e, -, he, -, hk⟩ := exists_homeomorph_image_closedBall_of_isJordanCurve
    (isCompact_filledJuliaSet c) hj hx
  exact ⟨e, he, hk⟩

/-- Puncturing the Julia set disconnects it exactly when the same
puncture disconnects the filled Julia set. -/
theorem isPreconnected_juliaSet_sdiff_iff (c z : ℂ) :
    IsPreconnected (juliaSet c \ {z}) ↔ IsPreconnected (filledJuliaSet c \ {z}) :=
  isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl
    (isCompact_filledJuliaSet c) (isConnected_compl_filledJuliaSet c).isPreconnected z

/-- The filled and unfilled connected Julia sets have cut points
simultaneously. -/
theorem hasCutPoint_juliaSet_iff_filledJuliaSet (hc : c ∈ mandelbrotSet) :
    HasCutPoint (juliaSet c) ↔ HasCutPoint (filledJuliaSet c) :=
  hasCutPoint_frontier_iff (isCompact_filledJuliaSet c)
    (isConnected_filledJuliaSet_of_mem hc).isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Cut points of a locally connected filled set characterise the
failure of the Julia set to be a Jordan curve. -/
theorem hasCutPoint_filledJuliaSet_iff [LocallyConnectedSpace (juliaSet c)] :
    HasCutPoint (filledJuliaSet c) ↔ ¬IsJordanCurve (juliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact hasCutPoint_iff_not_isJordanCurve_frontier (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace.isPreconnected
    (isConnected_compl_filledJuliaSet c).isPreconnected (nontrivial_filledJuliaSet c)

/-- Among locally connected quadratic Julia sets those without cut
points are precisely the Jordan curves. -/
theorem hasCutPoint_juliaSet_iff [LocallyConnectedSpace (juliaSet c)] :
    HasCutPoint (juliaSet c) ↔ ¬IsJordanCurve (juliaSet c) :=
  (hasCutPoint_juliaSet_iff_filledJuliaSet
    mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet).trans hasCutPoint_filledJuliaSet_iff

end TopologyByExample
