/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticShape
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHomology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLocalTopology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticIntervals
public import TopologyByExample.Theorems.PlanarLipschitz.JuliaLocus
public import TopologyByExample.Theorems.PlanarLipschitz.CommonJulia
public import TopologyByExample.Theorems.PlaneTopology.ComplexSubspaces
public import TopologyByExample.Theorems.PlaneTopology.FullJordanDiscs
public import TopologyByExample.Theorems.CompactPlaneDimension
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.TotallyDisconnectedInterior

/-!
# Filled quadratic Julia sets

We identify the intrinsic closed-disc condition with the Jordan
property of the Julia set. Covering dimension detects whether the
interior is empty even without local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti Metric

namespace TopologyByExample

variable {c : ℂ}

/-- A filled Julia set is a topological closed disc exactly when its
Julia set is a topological circle. Neither local connectedness nor
connectedness is required as an assumption. -/
theorem homeomorph_closedBall_filledJuliaSet_iff :
    Nonempty (filledJuliaSet c ≃ₜ closedBall (0 : ℂ) 1) ↔ IsJordanCurve (juliaSet c) := by
  have aux (hc : IsConnected (filledJuliaSet c)) :
      IsJordanCurve (juliaSet c) ↔ Nonempty (filledJuliaSet c ≃ₜ closedBall (0 : ℂ) 1) :=
    isJordanCurve_frontier_iff_homeomorph_closedBall (isCompact_filledJuliaSet c)
      hc.isPreconnected (isConnected_compl_filledJuliaSet c).isPreconnected
      (nontrivial_filledJuliaSet c)
  constructor
  · rintro ⟨e⟩
    have := isConnected_iff_connectedSpace.mp
      (isConnected_closedBall (x := (0 : ℂ)) zero_le_one)
    have hc := e.symm.surjective.connectedSpace e.symm.continuous
    exact (aux (isConnected_iff_connectedSpace.mpr hc)).mpr ⟨e⟩
  · intro hj
    exact (aux (isConnected_juliaSet_iff_filledJuliaSet.mp hj.isConnected)).mp hj

/-- The two possible sides of the dimension-one test are precisely
the two possibilities for the interior of the filled set. -/
theorem dimAtMostOneSpace_filledJuliaSet_iff :
    DimAtMostOneSpace (filledJuliaSet c) ↔ interior (filledJuliaSet c) = ∅ :=
  dimAtMostOneSpace_iff_interior_eq_empty (isCompact_filledJuliaSet c)

/-- There is no open set of bounded orbits in the escaping case. -/
theorem interior_filledJuliaSet_of_notMem (hc : c ∉ mandelbrotSet) :
    interior (filledJuliaSet c) = ∅ :=
  interior_eq_empty_of_isTotallyDisconnected (isTotallyDisconnected_filledJuliaSet_of_notMem hc)

namespace FilledQuadraticJuliaSets

/-- Each filled Julia set has at least two points. -/
theorem nontrivial (c : ℂ) : Nontrivial (filledJuliaSet c) :=
  (nontrivial_filledJuliaSet c).coe_sort

/-- Filled Julia sets are nonempty. -/
theorem nonempty (c : ℂ) : Nonempty (filledJuliaSet c) :=
  (nonempty_filledJuliaSet c).to_subtype

/-- Filled Julia sets are compact. -/
theorem compactSpace (c : ℂ) : CompactSpace (filledJuliaSet c) :=
  isCompact_iff_compactSpace.mp (isCompact_filledJuliaSet c)

/-- Bounded critical orbit implies connectedness. -/
theorem preconnectedSpace (hc : c ∈ mandelbrotSet) : PreconnectedSpace (filledJuliaSet c) :=
  isPreconnected_iff_preconnectedSpace.mp (isConnected_filledJuliaSet_of_mem hc).isPreconnected

/-- Escape of the critical orbit implies disconnectedness. -/
theorem not_preconnectedSpace (hc : c ∉ mandelbrotSet) : ¬PreconnectedSpace (filledJuliaSet c) :=
  fun h ↦ hc (isConnected_filledJuliaSet_iff.mp
    ⟨nonempty_filledJuliaSet c, isPreconnected_iff_preconnectedSpace.mpr h⟩)

/-- A locally connected Julia set gives contractibility of the filling. -/
theorem contractibleSpace (hl : LocallyConnectedSpace (juliaSet c)) :
    ContractibleSpace (filledJuliaSet c) :=
  @contractibleSpace_filledJuliaSet c hl

/-- The same condition gives the fixed point property. -/
theorem fixedPointProperty (hl : LocallyConnectedSpace (juliaSet c)) :
    FixedPointProperty (filledJuliaSet c) :=
  @fixedPointProperty_filledJuliaSet c hl

/-- A single bounded complementary domain rules out a cut point. -/
theorem not_hasCutPoint (hl : LocallyConnectedSpace (juliaSet c))
    (hi : IsConnected (interior (filledJuliaSet c))) : ¬HasCutPoint (filledJuliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr hl
  exact fun h ↦ (@hasCutPoint_filledJuliaSet_iff c hl).mp h
    ((isJordanCurve_juliaSet_iff hi.nonempty).mpr hi.isPreconnected)

/-- An empty interior gives cut points in the locally connected case. -/
theorem hasCutPoint_of_empty (hl : LocallyConnectedSpace (juliaSet c))
    (hi : interior (filledJuliaSet c) = ∅) : HasCutPoint (filledJuliaSet c) :=
  (@hasCutPoint_filledJuliaSet_iff c hl).mpr fun h ↦
    (interior_filledJuliaSet_nonempty_of_isJordanCurve h).ne_empty hi

/-- More than one bounded complementary domain also gives cut points. -/
theorem hasCutPoint_of_many (hl : LocallyConnectedSpace (juliaSet c))
    (hi : ¬IsPreconnected (interior (filledJuliaSet c))) : HasCutPoint (filledJuliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr hl
  refine (@hasCutPoint_filledJuliaSet_iff c hl).mpr fun hj ↦ hi ?_
  exact (isJordanCurve_juliaSet_iff (interior_filledJuliaSet_nonempty_of_isJordanCurve hj)).mp hj

end FilledQuadraticJuliaSets

end TopologyByExample
