/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.CWFixedCategoryCompact
public import TopologyByExample.Theorems.CWFixedCategoryFan
import Mathlib.Topology.Separation.AlexandrovDiscrete
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.TinyBundle063

/-!
# Local compactness from products of CW-complexes

The open cells form a compact-finite cover by sets with compact closure.
Countable fan tightness makes this cover locally finite. Conversely the
perfect normality of CW-complexes makes local compactness imply first
countability. In particular the cylinder of a CW-complex is Fréchet–Urysohn
exactly when the complex is locally compact, and so is its square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X] [h : CWComplexSpace X]

/-- Countable fan tightness forces local compactness in a CW-complex. -/
theorem cw_locallyCompact_of_fanTightness (hf : FanTightness .fin X) :
    LocallyCompactSpace X := by
  have : T2Space X := h.t2
  have : SequentialSpace X := cw_sequential
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  have : WeaklyLocallyCompactSpace X := by
    refine hf.weaklyLocallyCompact_of_compact_finite_cover
      (fun c : Σ n, cw.cell n ↦ cwOpenCell c.1 c.2) ?_ ?_ (fun _ ↦ cw_isCompact_finite_openCells)
    · intro x
      have hu : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
        CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ x :
        x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
      exact ⟨⟨n, i⟩, hi⟩
    · intro c
      rw [cwOpenCell, RelCWComplex.closure_openCell_eq_closedCell]
      exact RelCWComplex.isCompact_closedCell
  infer_instance

/-- Local compactness and perfect normality give first countability. -/
theorem cw_firstCountable_of_locallyCompact [LocallyCompactSpace X] :
    FirstCountableTopology X := by
  have : PerfectlyNormalSpace X := cw_perfectlyNormal
  exact firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- Countable fan tightness characterizes local compactness for CW-complexes. -/
theorem cw_fanTightness_iff_locallyCompact : FanTightness .fin X ↔ LocallyCompactSpace X := by
  refine ⟨cw_locallyCompact_of_fanTightness, fun hl ↦ ?_⟩
  have := cw_firstCountable_of_locallyCompact (X := X)
  exact FanTightness.of_firstCountable.of_strong

/-- A non-Alexandrov first-countable factor tests local compactness of a CW-complex. -/
theorem cw_frechet_prod_iff_locallyCompact {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] (hy : ¬ AlexandrovDiscrete Y) :
    FrechetUrysohnSpace (X × Y) ↔ LocallyCompactSpace X := by
  constructor
  · intro hp
    exact cw_locallyCompact_of_fanTightness (FanTightness.of_frechet_prod hy)
  · intro hl
    have := cw_firstCountable_of_locallyCompact (X := X)
    infer_instance

/-- The cylinder of a CW-complex is Fréchet–Urysohn exactly when
the complex is locally compact. -/
theorem cw_frechet_cylinder_iff_locallyCompact :
    FrechetUrysohnSpace (X × I) ↔ LocallyCompactSpace X := by
  apply cw_frechet_prod_iff_locallyCompact
  intro ha
  have : Subsingleton I := subsingleton_of_preconnected_totallyDisconnected
  exact zero_ne_one (Subsingleton.elim (0 : I) 1)

/-- The square of a CW-complex is Fréchet–Urysohn exactly when
the complex is locally compact. -/
theorem cw_frechet_square_iff_locallyCompact :
    FrechetUrysohnSpace (X × X) ↔ LocallyCompactSpace X := by
  constructor
  · intro hp
    have : T2Space X := h.t2
    by_cases ha : AlexandrovDiscrete X
    · infer_instance
    exact cw_locallyCompact_of_fanTightness (FanTightness.of_frechet_prod ha)
  · intro hl
    have := cw_firstCountable_of_locallyCompact (X := X)
    infer_instance

/-- In the presence of the fixed-point property, countable fan tightness
forces a CW-complex to be compact. -/
theorem cw_fixedPointProperty_compact_of_fanTightness [FixedPointProperty X]
    (hf : FanTightness .fin X) : CompactSpace X := by
  have := cw_locallyCompact_of_fanTightness hf
  have : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  by_contra hnc
  exact cw_connected_locallyCompact_noncompact_not_fixedPointProperty hnc inferInstance

end TopologyByExample.CWComplexes

namespace TopologyByExample.CWStar

/-- Thickening an infinite CW-star by an interval destroys the
Fréchet–Urysohn property. -/
theorem not_frechet_cylinder {ι : Type*} [Infinite ι] :
    ¬ FrechetUrysohnSpace (CWStar ι × I) := by
  have := cwComplexSpace (ι := ι)
  exact fun h ↦ not_locallyCompactSpace (CWComplexes.cw_frechet_cylinder_iff_locallyCompact.mp h)

end TopologyByExample.CWStar
