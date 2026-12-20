/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamConeWitnesses
public import TopologyByExample.Spaces.LiphamFibres
public import TopologyByExample.Operators.SumReflection
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
import Mathlib.Tactic.TypeStar

/-!
# Cone blow-ups of the planar Lipham space with sums of fibres

Cone blow-ups `ConeBlowUp Planar planarPoint (D ⊕ E)` whose fibre is a topological sum with the
Arens square as one summand.

## Main results

The facts about the Arens square used here (`ArensSquare.exists_not_metrizableSpace`: some point
of the middle line has no metrizable open neighbourhood) are in `Spaces/LiphamFibres.lean`.

* `LiphamConeSums.ArensNatPowerCone` (row `100000100000?100000`),
  `LiphamConeSums.ArensSorgenfreyCone` (row `100001100010?100000`) and
  `LiphamConeSums.ArensSorgenfreyPlaneCone` (row `100001100000?100000`).
* `LiphamConeSums.FranklinSorgenfreyCone`: fibre the initial Franklin–Rajagopalan space plus the
  Sorgenfrey line, row `111101100000?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace LiphamConeSums

open MetricZFC LiphamDoubled SorgenfreyLine LiphamCone

attribute [local instance] ArensSquare.nonempty NaturalsContinuumPower.separableSpace

/-! ### The witnesses -/

attribute [local instance] planar_infinite
  LiphamMultiplied.planarPoint_neBot SorgenfreyLine.nontrivial

/-! Shared values of the cone blow-ups of the planar space below. -/

section Common

variable {D : Type} [TopologicalSpace D] [Nonempty D] [SeparableSpace D]

theorem biconnectedSpace' [TotallyDisconnectedSpace D] :
    BiconnectedSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.biconnectedSpace planar_isPreconnected_compl_singleton planarPoint_notMem
    planar_coreIntersection

theorem not_regularSpace' (h : ¬RegularSpace D) :
    ¬RegularSpace (ConeBlowUp Planar planarPoint D) :=
  ConeBlowUp.not_regularSpace_of_not h

end Common

/-- The cone blow-up of the planar space with fibre the Arens square plus `ℕ ^ 𝔠`
(`NaturalsContinuumPower`). -/
abbrev ArensNatPowerCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ NaturalsContinuumPower)

namespace ArensNatPowerCone

theorem nontrivial : Nontrivial ArensNatPowerCone := inferInstance

theorem t1Space : T1Space ArensNatPowerCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensNatPowerCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensNatPowerCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensNatPowerCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensNatPowerCone :=
  not_regularSpace' (not_regularSpace_sum_of_left ArensSquare.not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology ArensNatPowerCone :=
  ConeBlowUp.not_firstCountableTopology_of_not
    (not_firstCountableTopology_sum_of_right NaturalsContinuumPower.not_firstCountableTopology)

theorem separableSpace : SeparableSpace ArensNatPowerCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensNatPowerCone := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace ArensNatPowerCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ArensNatPowerCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace ArensNatPowerCone :=
  ConeBlowUp.not_lindelofSpace_of_not
    (not_lindelofSpace_sum_of_right NaturalsContinuumPower.not_lindelofSpace)

theorem not_paracompactSpace : ¬ParacompactSpace ArensNatPowerCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensNatPowerCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensNatPowerCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensNatPowerCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensNatPowerCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensNatPowerCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensNatPowerCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensNatPowerCone

/-- The cone blow-up of the planar space with fibre the Arens square plus the Sorgenfrey line. -/
abbrev ArensSorgenfreyCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ ℝₗ)

namespace ArensSorgenfreyCone

theorem nontrivial : Nontrivial ArensSorgenfreyCone := inferInstance

theorem t1Space : T1Space ArensSorgenfreyCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensSorgenfreyCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensSorgenfreyCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensSorgenfreyCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensSorgenfreyCone :=
  not_regularSpace' (not_regularSpace_sum_of_left ArensSquare.not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensSorgenfreyCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology ArensSorgenfreyCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace ArensSorgenfreyCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensSorgenfreyCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right SorgenfreyLine.not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace ArensSorgenfreyCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace ArensSorgenfreyCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem lindelofSpace : LindelofSpace ArensSorgenfreyCone :=
  have := lindelofSpace_sum_iff.2 ⟨(inferInstance : LindelofSpace ArensSquare),
    (inferInstance : LindelofSpace ℝₗ)⟩
  ConeBlowUp.lindelofSpace

theorem not_paracompactSpace : ¬ParacompactSpace ArensSorgenfreyCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensSorgenfreyCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensSorgenfreyCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensSorgenfreyCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensSorgenfreyCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensSorgenfreyCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensSorgenfreyCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensSorgenfreyCone

/-- The cone blow-up of the planar space with fibre the Arens square plus the Sorgenfrey
plane. -/
abbrev ArensSorgenfreyPlaneCone := ConeBlowUp Planar planarPoint (ArensSquare ⊕ (ℝₗ × ℝₗ))

namespace ArensSorgenfreyPlaneCone

theorem nontrivial : Nontrivial ArensSorgenfreyPlaneCone := inferInstance

theorem t1Space : T1Space ArensSorgenfreyPlaneCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace ArensSorgenfreyPlaneCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space ArensSorgenfreyPlaneCone := inferInstance

theorem not_regularSpace : ¬RegularSpace ArensSorgenfreyPlaneCone :=
  not_regularSpace' (not_regularSpace_sum_of_left ArensSquare.not_regularSpace)

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace ArensSorgenfreyPlaneCone :=
  fun _ ↦ not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem firstCountableTopology : FirstCountableTopology ArensSorgenfreyPlaneCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace ArensSorgenfreyPlaneCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right sorgenfreyPlane_not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_regularSpace inferInstance

theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace ArensSorgenfreyPlaneCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_lindelofSpace_of_not
    (not_lindelofSpace_sum_of_right SorgenfreyLine.not_lindelofSpace_prod)

theorem not_paracompactSpace : ¬ParacompactSpace ArensSorgenfreyPlaneCone := fun _ ↦
  not_normalSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet ArensSorgenfreyPlaneCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace ArensSorgenfreyPlaneCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace ArensSorgenfreyPlaneCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ArensSorgenfreyPlaneCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace ArensSorgenfreyPlaneCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_homogeneousSpace (sum_inl_not_metrizableSpace hm)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ArensSorgenfreyPlaneCone := by
  obtain ⟨m, hm⟩ := ArensSquare.exists_not_metrizableSpace
  exact ConeBlowUp.not_countableDenseHomogeneousSpace (sum_inl_not_metrizableSpace hm)

end ArensSorgenfreyPlaneCone

/-- The cone blow-up of the planar space with fibre the initial Franklin–Rajagopalan space plus
the Sorgenfrey line. -/
abbrev FranklinSorgenfreyCone :=
  ConeBlowUp Planar planarPoint (FranklinRajagopalanInitial ⊕ ℝₗ)

namespace FranklinSorgenfreyCone

theorem nontrivial : Nontrivial FranklinSorgenfreyCone := inferInstance

theorem t1Space : T1Space FranklinSorgenfreyCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace FranklinSorgenfreyCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint FranklinSorgenfreyCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space FranklinSorgenfreyCone := inferInstance

theorem regularSpace : RegularSpace FranklinSorgenfreyCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace FranklinSorgenfreyCone := inferInstance

theorem normalSpace : NormalSpace FranklinSorgenfreyCone := inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_perfectlyNormalSpace_of_not fun _ ↦
    FranklinRajagopalanInitial.not_perfectlyNormalSpace
      ((IsEmbedding.inl : IsEmbedding (Sum.inl : FranklinRajagopalanInitial → _ ⊕ ℝₗ))
        |>.isInducing.perfectlyNormalSpace)

theorem firstCountableTopology : FirstCountableTopology FranklinSorgenfreyCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace FranklinSorgenfreyCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology FranklinSorgenfreyCone :=
  ConeBlowUp.not_secondCountableTopology_of_not
    (not_secondCountableTopology_sum_of_right SorgenfreyLine.not_secondCountableTopology)

theorem not_metrizableSpace : ¬MetrizableSpace FranklinSorgenfreyCone := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace FranklinSorgenfreyCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_lindelofSpace_of_not fun h ↦
    FranklinRajagopalanInitial.not_lindelofSpace (lindelofSpace_sum_iff.1 h).1

theorem not_paracompactSpace : ¬ParacompactSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_paracompactSpace_of_not fun _ ↦ FranklinRajagopalanInitial.not_paracompactSpace
    ((IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : FranklinRajagopalanInitial → _ ⊕ ℝₗ))
      |>.paracompactSpace)

theorem hasCountableDispersionSet : HasCountableDispersionSet FranklinSorgenfreyCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace FranklinSorgenfreyCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace FranklinSorgenfreyCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_homogeneousSpace (d := Sum.inr (0 : ℝₗ))
    (sum_inr_not_metrizableSpace fun _ hV h0 ↦
      LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace FranklinSorgenfreyCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace (d := Sum.inr (0 : ℝₗ))
    (sum_inr_not_metrizableSpace fun _ hV h0 ↦
      LiphamSharp.sorgenfreyLine_not_metrizableSpace_of_mem hV h0)

end FranklinSorgenfreyCone

end LiphamConeSums

end TopologyByExample
