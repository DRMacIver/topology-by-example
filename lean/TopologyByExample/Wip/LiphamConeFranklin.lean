/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamConeSums
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# The cone blow-up with fibre the Franklin–Rajagopalan space plus a compactification

The cone blow-up of the planar Lipham space whose fibre is the sum of the Franklin–Rajagopalan
space with the one-point compactification of the rational sequence topology.

## Main results

* `LiphamConeFranklin.not_metrizableSpace_of_not_isCountablyGenerated`: a point whose
  neighbourhood filter is not countably generated has no metrizable open neighbourhood.
* `LiphamConeFranklin.onePoint_rationalSequence_not_isCountablyGenerated`: the point at infinity
  of the one-point compactification of the rational sequence topology has no countable
  neighbourhood base.
* `LiphamConeFranklin.FranklinPlusCone`: the witness, row `111100100000?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace LiphamConeFranklin

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums

/-- A point whose neighbourhood filter is not countably generated has no metrizable open
neighbourhood. -/
theorem not_metrizableSpace_of_not_isCountablyGenerated {X : Type*} [TopologicalSpace X] {x : X}
    (hx : ¬(𝓝 x).IsCountablyGenerated) (V : Set X) (hV : IsOpen V) (hxV : x ∈ V) :
    ¬MetrizableSpace V := fun _ ↦ by
  let := metrizableSpaceMetric V
  apply hx
  rw [← hV.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hxV⟩]
  infer_instance

/-- The point at infinity of the one-point compactification of the rational sequence topology
has no countable neighbourhood base: every other point has one. -/
theorem onePoint_rationalSequence_not_isCountablyGenerated :
    ¬(𝓝 (∞ : OnePoint RationalSequence)).IsCountablyGenerated := fun h ↦
  RationalSequence.not_firstCountableTopology_onePoint ⟨fun x ↦ by
    induction x using OnePoint.rec with
    | infty => exact h
    | coe a =>
      rw [← isOpenEmbedding_coe.map_nhds_eq]
      infer_instance⟩

theorem franklin_not_paracompactSpace : ¬ParacompactSpace FranklinRajagopalan := fun _ ↦
  FranklinRajagopalan.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

theorem franklin_not_lindelofSpace : ¬LindelofSpace FranklinRajagopalan := fun _ ↦
  franklin_not_paracompactSpace inferInstance

attribute [local instance] RationalSequence.scatteredSpace planar_infinite

/-- The cone blow-up of the planar space with fibre the Franklin–Rajagopalan space plus the
one-point compactification of the rational sequence topology. -/
abbrev FranklinPlusCone :=
  ConeBlowUp Planar planarPoint (FranklinRajagopalan ⊕ OnePoint RationalSequence)

namespace FranklinPlusCone

theorem nontrivial : Nontrivial FranklinPlusCone := inferInstance

theorem t1Space : T1Space FranklinPlusCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace FranklinPlusCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint FranklinPlusCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space FranklinPlusCone := inferInstance

theorem regularSpace : RegularSpace FranklinPlusCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace FranklinPlusCone := inferInstance

theorem normalSpace : NormalSpace FranklinPlusCone := inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinPlusCone :=
  ConeBlowUp.not_perfectlyNormalSpace_of_not
    FranklinRajagopalan.not_perfectlyNormalSpace_sum_onePoint

theorem not_firstCountableTopology : ¬FirstCountableTopology FranklinPlusCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (not_firstCountableTopology_sum_of_right RationalSequence.not_firstCountableTopology_onePoint)

theorem separableSpace : SeparableSpace FranklinPlusCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology FranklinPlusCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace FranklinPlusCone := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace FranklinPlusCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace FranklinPlusCone :=
  ConeBlowUp.not_lindelofSpace_of_not fun h ↦
    franklin_not_lindelofSpace (lindelofSpace_sum_iff.1 h).1

theorem not_paracompactSpace : ¬ParacompactSpace FranklinPlusCone :=
  ConeBlowUp.not_paracompactSpace_of_not fun _ ↦ franklin_not_paracompactSpace
    ((IsClosedEmbedding.inl : IsClosedEmbedding
      (Sum.inl : FranklinRajagopalan → _ ⊕ OnePoint RationalSequence)).paracompactSpace)

theorem hasCountableDispersionSet : HasCountableDispersionSet FranklinPlusCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinPlusCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace FranklinPlusCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace FranklinPlusCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace FranklinPlusCone :=
  ConeBlowUp.not_homogeneousSpace (d := Sum.inr ∞) (sum_inr_not_metrizableSpace
    (not_metrizableSpace_of_not_isCountablyGenerated
      onePoint_rationalSequence_not_isCountablyGenerated))

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace FranklinPlusCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := Sum.inr ∞) (sum_inr_not_metrizableSpace
    (not_metrizableSpace_of_not_isCountablyGenerated
      onePoint_rationalSequence_not_isCountablyGenerated))

end FranklinPlusCone

end LiphamConeFranklin

end TopologyByExample
