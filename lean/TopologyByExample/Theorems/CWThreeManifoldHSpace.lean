/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldLowIsotopy
public import TopologyByExample.Theorems.ThreeCellGroup
import TopologyByExample.Spaces.CWConnectedSumCharts
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A restriction on the simply connected case

A homogeneous simply connected compact CW-complex of Euler characteristic
zero with the homeomorphism fixed-point property would admit an H-space
structure. Its top cell is three-dimensional, so the multiplication can
be constructed by collapsing the exterior of the cell.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWConnectedSum

private theorem hSpace_of_simple_three {X : Type} [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [HomogeneousSpace X] [SimplyConnectedSpace X]
    [hχ : EulerCharacteristicZeroSpace X] [HomeomorphismFixedPointProperty X] :
    AdmitsHSpaceStructure X := by
  have : T2Space X := CWComplexSpace.t2
  have := simplyConnected_trivialFirstHomology (X := X)
  obtain ⟨d, A, ⟨a⟩, ha⟩ := exists_top_cell (X := X)
  have h := (charts_of_open_cell a).out
  obtain rfl := dimension_three_of_homeomorphismFixedPointProperty h
  exact a.three_hSpace ha h hχ

/-- Under homogeneity, compactness, simple connectedness, Euler characteristic
zero and the homeomorphism fixed-point property force a CW-complex to admit
an H-space structure. -/
theorem cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace
    {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    [SimplyConnectedSpace X] [EulerCharacteristicZeroSpace X] [HomeomorphismFixedPointProperty X] :
    AdmitsHSpaceStructure X := by
  have : MetrizableSpace X := cw_compact_metrizable
  let := metrizableSpaceMetric X
  obtain ⟨_, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have : Small.{0} X := small_of_injective he.injective
  let e : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  have := e.compactSpace
  have := (Homeomorph.cwComplexSpace_iff e).mp inferInstance
  have := (Homeomorph.homogeneousSpace_iff e).mp inferInstance
  have := (Homeomorph.simplyConnectedSpace_iff e).mp inferInstance
  have := (Homeomorph.eulerCharacteristicZeroSpace_iff e).mp inferInstance
  have := (Homeomorph.homeomorphismFixedPointProperty_iff e).mp inferInstance
  exact (Homeomorph.admitsHSpaceStructure_iff e).mpr hSpace_of_simple_three

assert_standard_axioms cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace

end TopologyByExample.CWComplexes
