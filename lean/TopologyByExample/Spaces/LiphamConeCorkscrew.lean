/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamConeSums
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
import Mathlib.Tactic.TypeStar

/-!
# Cone blow-ups with the deleted rational Bernstein–Niemytzki corkscrew as fibre

## Main results

The fact used about the fibre, that the upper end of the deleted rational Bernstein–Niemytzki
corkscrew has no metrizable open neighbourhood (the localised Jones argument of
`Theorems/DoubleJonesLocal.lean`), is in `Spaces/LiphamFibres.lean`.

* `LiphamConeCorkscrew.CorkscrewCone` (row `110001100000?100000`) and
  `LiphamConeCorkscrew.CorkscrewNatPowerCone` (row `110000100000?100000`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

namespace LiphamConeCorkscrew

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew, the fibre below. -/
abbrev Corkscrew := DeletedRatNiemytzkiCorkscrew

attribute [local instance] DeletedRatNiemytzkiCorkscrew.nonempty

attribute [local instance] planar_infinite NaturalsContinuumPower.separableSpace
  LiphamMultiplied.planarPoint_neBot

/-- The cone blow-up of the planar space with fibre the deleted rational Bernstein–Niemytzki
corkscrew. -/
abbrev CorkscrewCone := ConeBlowUp Planar planarPoint Corkscrew

namespace CorkscrewCone

theorem nontrivial : Nontrivial CorkscrewCone := inferInstance

theorem t1Space : T1Space CorkscrewCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace CorkscrewCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint CorkscrewCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space CorkscrewCone := inferInstance

theorem regularSpace : RegularSpace CorkscrewCone := inferInstance

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewCone :=
  ConeBlowUp.not_completelyRegularSpace_of_not
    DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

theorem not_normalSpace : ¬NormalSpace CorkscrewCone := fun _ ↦
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology CorkscrewCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace CorkscrewCone := ConeBlowUp.separableSpace

theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewCone := fun _ ↦ by
  let := metrizableSpaceMetric CorkscrewCone
  exact not_completelyRegularSpace inferInstance

theorem not_secondCountableTopology : ¬SecondCountableTopology CorkscrewCone := fun _ ↦
  not_metrizableSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CorkscrewCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CorkscrewCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CorkscrewCone := fun _ ↦
  not_paracompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet CorkscrewCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CorkscrewCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace CorkscrewCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace CorkscrewCone :=
  ConeBlowUp.not_homogeneousSpace (d := DeletedRatNiemytzkiCorkscrew.top)
    DeletedRatNiemytzkiCorkscrew.not_metrizableSpace_of_mem

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace CorkscrewCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := DeletedRatNiemytzkiCorkscrew.top)
    DeletedRatNiemytzkiCorkscrew.not_metrizableSpace_of_mem

end CorkscrewCone

/-- The cone blow-up of the planar space with fibre the deleted corkscrew plus `ℕ ^ 𝔠`. -/
abbrev CorkscrewNatPowerCone := ConeBlowUp Planar planarPoint (Corkscrew ⊕ NaturalsContinuumPower)

namespace CorkscrewNatPowerCone

theorem nontrivial : Nontrivial CorkscrewNatPowerCone := inferInstance

theorem t1Space : T1Space CorkscrewNatPowerCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace CorkscrewNatPowerCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint CorkscrewNatPowerCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space CorkscrewNatPowerCone := inferInstance

theorem regularSpace : RegularSpace CorkscrewNatPowerCone := inferInstance

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_completelyRegularSpace_of_not
    (not_completelyRegularSpace_sum_of_left
      DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace)

theorem not_normalSpace : ¬NormalSpace CorkscrewNatPowerCone := fun _ ↦
  not_completelyRegularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CorkscrewNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology CorkscrewNatPowerCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (not_firstCountableTopology_sum_of_right NaturalsContinuumPower.not_firstCountableTopology)

theorem separableSpace : SeparableSpace CorkscrewNatPowerCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology CorkscrewNatPowerCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace CorkscrewNatPowerCone := fun _ ↦ by
  let := metrizableSpaceMetric CorkscrewNatPowerCone
  exact not_completelyRegularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CorkscrewNatPowerCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CorkscrewNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CorkscrewNatPowerCone := fun _ ↦
  not_paracompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet CorkscrewNatPowerCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace CorkscrewNatPowerCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CorkscrewNatPowerCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_homogeneousSpace (d := Sum.inl DeletedRatNiemytzkiCorkscrew.top)
    (sum_inl_not_metrizableSpace DeletedRatNiemytzkiCorkscrew.not_metrizableSpace_of_mem)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace CorkscrewNatPowerCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := Sum.inl DeletedRatNiemytzkiCorkscrew.top)
    (sum_inl_not_metrizableSpace DeletedRatNiemytzkiCorkscrew.not_metrizableSpace_of_mem)

end CorkscrewNatPowerCone

end LiphamConeCorkscrew

end TopologyByExample
