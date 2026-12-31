/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldLowIsotopy
public import TopologyByExample.Theorems.ThreeCellGroup
import TopologyByExample.Spaces.CWConnectedSumCharts
import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Theorems.PL.Manifold.Dimension
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Multiplication on a simply connected three-manifold

Compare the coordinates on a top cell with the manifold charts. In
dimension three the quotient collapsing its exterior is a sphere with
a group law. With simple connectivity and vanishing Euler characteristic,
the multiplication lifts up to homotopy to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWConnectedSum LocalModels

private theorem hSpace_of_simple_three {X : Type} [TopologicalSpace X] [CWComplexSpace X]
    [CompactSpace X] [SimplyConnectedSpace X] [hχ : EulerCharacteristicZeroSpace X]
    (h : ∀ x : X, At x (Fin 3 → ℝ)) :
    AdmitsHSpaceStructure X := by
  have : T2Space X := CWComplexSpace.t2
  have : HomogeneousSpace X := LocalModels.homogeneous ⟨3, h⟩
  obtain ⟨d, A, ⟨a⟩, ha⟩ := exists_top_cell (X := X)
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hd := ((charts_of_open_cell a).out x).finrank_eq (h x)
  rw [Module.finrank_pi, Module.finrank_pi, Fintype.card_fin, Fintype.card_fin] at hd
  subst d
  exact a.three_hSpace ha h hχ

/-- A simply connected closed three-manifold with a CW structure and Euler
characteristic zero admits an H-space structure. -/
theorem cw_simplyConnected_three_hSpace
    {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [SimplyConnectedSpace X] [EulerCharacteristicZeroSpace X] (h : ∀ x : X, At x (Fin 3 → ℝ)) :
    AdmitsHSpaceStructure X := by
  have : MetrizableSpace X := cw_compact_metrizable
  let := metrizableSpaceMetric X
  obtain ⟨_, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have : Small.{0} X := small_of_injective he.injective
  let e : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  have := e.compactSpace
  have := (Homeomorph.cwComplexSpace_iff e).mp inferInstance
  have := (Homeomorph.simplyConnectedSpace_iff e).mp inferInstance
  have := (Homeomorph.eulerCharacteristicZeroSpace_iff e).mp inferInstance
  exact (Homeomorph.admitsHSpaceStructure_iff e).mpr
    (hSpace_of_simple_three ((charts_iff e).mp ⟨h⟩).out)

/-- Under homogeneity, compactness, simple connectedness, Euler characteristic
zero and the homeomorphism fixed-point property force a CW-complex to admit
an H-space structure. -/
theorem cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace
    {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    [SimplyConnectedSpace X] [EulerCharacteristicZeroSpace X] [HomeomorphismFixedPointProperty X] :
    AdmitsHSpaceStructure X := by
  have := simplyConnected_trivialFirstHomology (X := X)
  obtain ⟨d, h⟩ := (cw_compact_homogeneous_manifold (X := X)).1.out
  obtain rfl := dimension_three_of_homeomorphismFixedPointProperty h
  exact cw_simplyConnected_three_hSpace h

assert_standard_axioms cw_simplyConnected_three_hSpace
assert_standard_axioms cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace

end TopologyByExample.CWComplexes
