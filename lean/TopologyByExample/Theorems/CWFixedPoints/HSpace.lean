/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.FromCW
public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Cover
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.CWLefschetz
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.MetricSpace.PiNat

/-!
# The fixed point property for compact connected CW H-spaces

A compact connected CW H-space has the fixed point property exactly
when it is contractible. The key implication constructs a fixed point
free self-map when the Euler characteristic vanishes. No assumption
of regularity is made on the characteristic maps of the CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CWComplexes

open FixedPointIndex

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [PreconnectedSpace X]
    [CompactSpace X] [AdmitsHSpaceStructure X]

private theorem small_hSpace_motion {Y : Type} [TopologicalSpace Y] [CWComplexSpace Y]
    [ConnectedSpace Y] [CompactSpace Y] [AdmitsHSpaceStructure Y]
    (hχ : EulerCharacteristicZeroSpace Y) : ¬ FixedPointProperty Y := by
  have : T2Space Y := CWComplexSpace.t2
  obtain ⟨W⟩ := CWComplexSpace.cw (X := Y)
  have : Finite (Σ n, W.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  exact (ClassicalCells.cells Y).motion inferInstance hχ

/-- A compact connected CW H-space of Euler characteristic zero admits
a continuous self-map without fixed points. -/
theorem cw_compact_connected_hSpace_eulerZero_not_fixedPointProperty
    [hχ : EulerCharacteristicZeroSpace X] : ¬ FixedPointProperty X := by
  obtain ⟨h⟩ := AdmitsHSpaceStructure.out (X := X)
  have : ConnectedSpace X := ⟨⟨h.e⟩⟩
  have : TopologicalSpace.MetrizableSpace X := cw_compact_metrizable
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨_, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have : Small.{0} X := small_of_injective he.injective
  let d : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  have := d.compactSpace
  have := d.surjective.connectedSpace d.continuous
  have := (Homeomorph.cwComplexSpace_iff d).mp inferInstance
  have := (Homeomorph.admitsHSpaceStructure_iff d).mp inferInstance
  intro hf
  exact small_hSpace_motion ((Homeomorph.eulerCharacteristicZeroSpace_iff d).mp hχ)
    ((Homeomorph.fixedPointProperty_iff d).mp hf)

/-- Positive-dimensional rational homology prevents the fixed point
property on a compact connected CW H-space. -/
theorem cw_compact_connected_hSpace_not_rationallyAcyclic_not_fixedPointProperty
    (h : ¬ RationallyAcyclicSpace X) : ¬ FixedPointProperty X :=
  cw_compact_connected_hSpace_eulerZero_not_fixedPointProperty
    (hχ := cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero h)

/-- The fixed point property on a compact connected CW H-space is
equivalent to contractibility. -/
theorem cw_compact_connected_hSpace_fixedPointProperty_iff_contractible :
    FixedPointProperty X ↔ ContractibleSpace X := by
  constructor
  · intro h
    by_contra hn
    exact cw_compact_connected_hSpace_eulerZero_not_fixedPointProperty
      (hχ := cw_compact_connected_hSpace_not_contractible_eulerZero hn) h
  intro h
  have : RationallyAcyclicSpace X := contractible_rationallyAcyclic
  exact cw_compact_rationallyAcyclic_fixedPointProperty

assert_standard_axioms cw_compact_connected_hSpace_fixedPointProperty_iff_contractible

end TopologyByExample.CWComplexes
