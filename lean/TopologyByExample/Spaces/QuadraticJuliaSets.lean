/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticShape
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHomology
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGroups
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticIntervals
public import TopologyByExample.Theorems.PlanarLipschitz.JuliaLocus
public import TopologyByExample.Theorems.PlanarLipschitz.CommonJulia
public import TopologyByExample.Theorems.PlaneTopology.ComplexSubspaces
public import TopologyByExample.Theorems.CompleteMetricArcs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Spaces.CWCircleBase

/-!
# Quadratic Julia sets

This family is indexed by a complex parameter. We distinguish the circle,
dendrite and infinitely many complementary domain cases by the interior
of the filled set. Outside the connectedness locus the Julia set is a
Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- The Julia set is a Jordan curve exactly when it is locally connected
and the interior of the filled set is connected and nonempty. -/
theorem isJordanCurve_juliaSet_iff_isConnected_interior :
    IsJordanCurve (juliaSet c) ↔
      LocallyConnectedSpace (juliaSet c) ∧ IsConnected (interior (filledJuliaSet c)) := by
  have aux [LocallyConnectedSpace (juliaSet c)] (h : (interior (filledJuliaSet c)).Nonempty) :
      IsJordanCurve (juliaSet c) ↔ IsPreconnected (interior (filledJuliaSet c)) := by
    have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
    exact isJordanCurve_juliaSet_iff h
  constructor
  · intro hj
    obtain ⟨e⟩ := isJordanCurve_iff.mp hj
    have hc := e.isOpenEmbedding.locallyConnectedSpace
    have h := interior_filledJuliaSet_nonempty_of_isJordanCurve hj
    exact ⟨hc, h, (aux h).mp hj⟩
  · rintro ⟨_, h⟩
    exact (aux h.nonempty).mpr h.isPreconnected

/-- Local connectedness together with absence of cut points recognises
the plane Jordan curves among all quadratic Julia sets. -/
theorem isJordanCurve_juliaSet_iff_no_cut :
    IsJordanCurve (juliaSet c) ↔
      LocallyConnectedSpace (juliaSet c) ∧ ¬HasCutPoint (juliaSet c) := by
  constructor
  · intro hj
    have h := (isJordanCurve_juliaSet_iff_isConnected_interior.mp hj).1
    exact ⟨h, fun hp ↦ hasCutPoint_juliaSet_iff.mp hp hj⟩
  · rintro ⟨_, h⟩
    exact of_not_not (hasCutPoint_juliaSet_iff.not.mp h)

namespace QuadraticJuliaSets

/-- The Julia set always has at least two points. -/
theorem nontrivial (c : ℂ) : Nontrivial (juliaSet c) :=
  (nontrivial_juliaSet c).coe_sort

/-- The Julia set is nonempty. -/
theorem nonempty (c : ℂ) : Nonempty (juliaSet c) :=
  (nontrivial_juliaSet c).nonempty.to_subtype

/-- Julia sets are compact. -/
theorem compactSpace (c : ℂ) : CompactSpace (juliaSet c) :=
  isCompact_iff_compactSpace.mp (isCompact_juliaSet c)

/-- The boundedness condition on the parameter gives connectedness. -/
theorem preconnectedSpace (hc : c ∈ mandelbrotSet) : PreconnectedSpace (juliaSet c) :=
  isPreconnected_iff_preconnectedSpace.mp (isConnected_juliaSet_of_mem hc).isPreconnected

/-- Connectedness fails when zero escapes. -/
theorem not_preconnectedSpace (hc : c ∉ mandelbrotSet) : ¬PreconnectedSpace (juliaSet c) :=
  fun h ↦ hc (isConnected_juliaSet_iff.mp
    ⟨(nontrivial_juliaSet c).nonempty, isPreconnected_iff_preconnectedSpace.mpr h⟩)

/-- Every locally connected quadratic Julia set is arc connected. -/
theorem arcConnectedSpace (hl : LocallyConnectedSpace (juliaSet c)) :
    ArcConnectedSpace (juliaSet c) := by
  have := compactSpace c
  have := preconnectedSpace (@mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet c hl)
  exact arcConnectedSpace_of_completelyMetrizable_locallyConnected

/-- The absence of bounded interior domains gives fixed points. -/
theorem fixedPointProperty (hl : LocallyConnectedSpace (juliaSet c))
    (hi : interior (filledJuliaSet c) = ∅) : FixedPointProperty (juliaSet c) :=
  (@fixedPointProperty_juliaSet_iff c hl).mpr hi

/-- Even one bounded interior domain obstructs fixed points. -/
theorem not_fixedPointProperty (hl : LocallyConnectedSpace (juliaSet c))
    (hi : (interior (filledJuliaSet c)).Nonempty) : ¬FixedPointProperty (juliaSet c) :=
  fun h ↦ hi.ne_empty ((@fixedPointProperty_juliaSet_iff c hl).mp h)

/-- Empty interior and local connectedness suffice for contractibility. -/
theorem contractibleSpace (hl : LocallyConnectedSpace (juliaSet c))
    (hi : interior (filledJuliaSet c) = ∅) : ContractibleSpace (juliaSet c) :=
  (@contractibleSpace_juliaSet_iff c hl).mpr hi

/-- Locally connected Julia sets with no bounded complementary domain have cut points. -/
theorem hasCutPoint_of_empty (hl : LocallyConnectedSpace (juliaSet c))
    (hi : interior (filledJuliaSet c) = ∅) : HasCutPoint (juliaSet c) :=
  (@hasCutPoint_juliaSet_iff c hl).mpr fun h ↦
    (interior_filledJuliaSet_nonempty_of_isJordanCurve h).ne_empty hi

/-- More than one bounded complementary domain gives cut points. -/
theorem hasCutPoint_of_many (hl : LocallyConnectedSpace (juliaSet c))
    (hi : ¬IsPreconnected (interior (filledJuliaSet c))) : HasCutPoint (juliaSet c) :=
  (@hasCutPoint_juliaSet_iff c hl).mpr fun h ↦
    hi (isJordanCurve_juliaSet_iff_isConnected_interior.mp h).2.isPreconnected

/-- A single bounded complementary domain gives a circle. -/
theorem jordan (hl : LocallyConnectedSpace (juliaSet c))
    (hi : IsConnected (interior (filledJuliaSet c))) : IsJordanCurve (juliaSet c) :=
  isJordanCurve_juliaSet_iff_isConnected_interior.mpr ⟨hl, hi⟩

/-- A locally connected Julia set with just one bounded complementary
domain carries a compatible group structure. -/
theorem admitsTopologicalGroupStructure (hl : LocallyConnectedSpace (juliaSet c))
    (hi : IsConnected (interior (filledJuliaSet c))) :
    AdmitsTopologicalGroupStructure (juliaSet c) := by
  obtain ⟨e⟩ := isJordanCurve_iff.mp (jordan hl hi)
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr ⟨inferInstance, inferInstance⟩

/-- The Jordan case has vanishing Euler characteristic. -/
theorem eulerCharacteristicZeroSpace (hl : LocallyConnectedSpace (juliaSet c))
    (hi : IsConnected (interior (filledJuliaSet c))) :
    EulerCharacteristicZeroSpace (juliaSet c) := by
  obtain ⟨e⟩ := isJordanCurve_iff.mp (jordan hl hi)
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr
    CWManifolds.circle_eulerCharacteristicZero

/-- Several complementary domains inside the filled set obstruct semilocal
simple connectedness. -/
theorem not_semiSimple (hl : LocallyConnectedSpace (juliaSet c))
    (hi : ¬IsPreconnected (interior (filledJuliaSet c))) :
    ¬LocalHomotopy.SemiSimple (juliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr hl
  exact semiSimple_juliaSet_iff.not.mpr hi

/-- A nonabelian fundamental group occurs in the same case. -/
theorem not_abelianFundamentalGroupSpace (hl : LocallyConnectedSpace (juliaSet c))
    (hi : ¬IsPreconnected (interior (filledJuliaSet c))) :
    ¬AbelianFundamentalGroupSpace (juliaSet c) :=
  (@abelianFundamentalGroup_juliaSet_iff c hl).not.mpr hi

end QuadraticJuliaSets

end TopologyByExample
