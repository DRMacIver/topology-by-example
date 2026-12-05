/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConeBlowUpBlocks
public import TopologyByExample.Theorems.MillerConeBlowUp
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Operators.Sum

/-!
# Three Miller cone blow-ups under the continuum hypothesis

The continuum power of the discrete naturals is separable and fails countable
metacompactness. Inserting its sum with the Sorgenfrey plane or a Jones corkscrew
as a closed fibre preserves that failure and the specified separation obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Topology TopologicalSpace Cardinal
namespace TopologyByExample

local instance : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace

private theorem badSum {Y : Type*} [TopologicalSpace Y] :
    ¬CountablyMetacompactSpace (NaturalsContinuumPower ⊕ Y) := by
  intro h
  have hc : IsClosedEmbedding (Sum.inl : NaturalsContinuumPower → NaturalsContinuumPower ⊕ Y) :=
    IsClosedEmbedding.inl
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum hc.countablyMetacompactSpace

private theorem not_normalSpace_sum_inr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬NormalSpace Y) : ¬NormalSpace (X ⊕ Y) :=
  fun hn ↦ h (normalSpace_sum_iff.mp hn).2

private theorem not_completelyRegularSpace_sum_inr {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬CompletelyRegularSpace Y) : ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun hcr ↦ h (completelyRegularSpace_sum_iff.mp hcr).2

private theorem not_functionallyHausdorffSpace_sum_inr {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : ¬FunctionallyHausdorffSpace Y) :
    ¬FunctionallyHausdorffSpace (X ⊕ Y) :=
  fun hfh ↦ h (functionallyHausdorffSpace_sum_iff.mp hfh).2

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine)`. -/
abbrev MillerPowerSorgenfreyBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine))

namespace MillerPowerSorgenfreyBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) : Nontrivial (MillerPowerSorgenfreyBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) :
    T2Space (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem completelyRegularSpace (hch : continuum.{0} = aleph 1) :
    CompletelyRegularSpace (MillerPowerSorgenfreyBlowUp hch) := inferInstance
theorem not_normalSpace (hch : continuum.{0} = aleph 1) :
    ¬NormalSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_normalSpace_of_not
    (not_normalSpace_sum_inr SorgenfreyLine.not_normalSpace_prod)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerSorgenfreyBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ (SorgenfreyLine × SorgenfreyLine)) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerSorgenfreyBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerSorgenfreyBlowUp

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew`. -/
abbrev MillerPowerDeletedCorkscrewBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew hch)

namespace MillerPowerDeletedCorkscrewBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) :
    Nontrivial (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) : T2Space (MillerPowerDeletedCorkscrewBlowUp hch) :=
  inferInstance
theorem regularSpace (hch : continuum.{0} = aleph 1) :
    RegularSpace (MillerPowerDeletedCorkscrewBlowUp hch) := inferInstance
theorem functionallyHausdorffSpace (hch : continuum.{0} = aleph 1) :
    FunctionallyHausdorffSpace (MillerPowerDeletedCorkscrewBlowUp hch) := inferInstance
theorem not_completelyRegularSpace (hch : continuum.{0} = aleph 1) :
    ¬CompletelyRegularSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_completelyRegularSpace_of_not
    (not_completelyRegularSpace_sum_inr DeletedSorgenfreyCorkscrew.not_completelyRegularSpace)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerDeletedCorkscrewBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ DeletedSorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerDeletedCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerDeletedCorkscrewBlowUp

/-- The Miller cone blow-up over `NaturalsContinuumPower ⊕ SorgenfreyCorkscrew`. -/
abbrev MillerPowerCorkscrewBlowUp (hch : continuum.{0} = aleph 1) : Type :=
  MillerConeBlowUp hch
    (NaturalsContinuumPower ⊕ SorgenfreyCorkscrew hch)

namespace MillerPowerCorkscrewBlowUp

theorem nonempty (hch : continuum.{0} = aleph 1) :
    Nonempty (MillerPowerCorkscrewBlowUp hch) := inferInstance
theorem nontrivial (hch : continuum.{0} = aleph 1) : Nontrivial (MillerPowerCorkscrewBlowUp hch) :=
  inferInstance
theorem t2Space (hch : continuum.{0} = aleph 1) :
    T2Space (MillerPowerCorkscrewBlowUp hch) := inferInstance
theorem regularSpace (hch : continuum.{0} = aleph 1) :
    RegularSpace (MillerPowerCorkscrewBlowUp hch) :=
  inferInstance
theorem not_functionallyHausdorffSpace (hch : continuum.{0} = aleph 1) :
    ¬FunctionallyHausdorffSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_functionallyHausdorffSpace_of_not
    (not_functionallyHausdorffSpace_sum_inr SorgenfreyCorkscrew.not_functionallyHausdorffSpace)
theorem biconnectedSpace (hch : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerPowerCorkscrewBlowUp hch) := by
  let _ : TotallyDisconnectedSpace
      (NaturalsContinuumPower ⊕ SorgenfreyCorkscrew hch) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact MillerConeBlowUp.biconnectedSpace
theorem not_hasDispersionPoint (hch : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_hasDispersionPoint
theorem not_stronglyConnectedSpace (hch : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_stronglyConnectedSpace
theorem not_countablyMetacompactSpace (hch : continuum.{0} = aleph 1) :
    ¬CountablyMetacompactSpace (MillerPowerCorkscrewBlowUp hch) :=
  MillerConeBlowUp.not_countablyMetacompactSpace_of_not
    badSum

end MillerPowerCorkscrewBlowUp

end TopologyByExample
