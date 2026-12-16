/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.WeakSeparationPFA

/-!
# Query-engine independence resolutions of six open problems

This module formalizes six independence results discovered automatically by the topological space
query engine across the unresolved open-problem catalogue:

* `TBE-OP-0407` (`RudinA9CompactHereditarilyNormalCountablyTightConvSeq`): consistent under
  `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` (relative to a supercompact cardinal) via Balogh's theorem, and
  consistently false under `◇` via Fedorchuk's compactum.
* `TBE-OP-1340` (`ChZfcBoundary02NotSequentialAndCountTight`) and `TBE-OP-1342`
  (`ChZfcBoundary04CountTightAndNotSeqCompact`): consistent under `◇` via the square of Ivanov's
  zero-dimensional compactum, and consistently false under `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂`.
* `TBE-OP-9381`, `TBE-OP-9470`, and `TBE-OP-10403`: each is equivalent to `¬ CH`, witnessed under
  `¬ CH` by Vaughan's space or the deleted Tychonoff plank (of cardinality `ℵ₁ < 𝔠`) and refuted
  under `CH` because every countable locally relatively compact space is strongly paracompact.

All arguments combine existing spaces, theorems, and forcing certificates already formalized in
the library; nothing here is claimed as mathematically new.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.QueryEngineIndependence

open Set Filter Topology Cardinal TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- Under `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂`, every infinite compact hereditarily normal Hausdorff space of
countable tightness contains a nontrivial convergent sequence (`TBE-OP-0407`, positive
    direction). -/
theorem op0407_of_pfa_tower
    (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ 𝔠 = Cardinal.aleph 2) :
    RudinA9CompactHereditarilyNormalCountablyTightConvSeq := by
  intro X _ hInf hComp hT5 hT2 hCT
  have : Infinite X := hInf
  have : CompactSpace X := hComp
  have : CompletelyNormalSpace X := hT5
  have : T2Space X := hT2
  have : CountablyTightSpace X := hCT
  by_contra hNoSeq
  have : KCSquare X := kcSquare_of_t2Space
  have : SequentiallyDiscreteSpace X :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hNoSeq
  have : AnticompactSpace X :=
    CompactHausdorff.anticompact_of_pfa_tower_kcSquare h.1 h.2.1
  have : Finite X := AnticompactSpace.finite
  exact not_finite X

/-- Under `◇`, Fedorchuk's compactum refutes `TBE-OP-0407`
(`RudinA9CompactHereditarilyNormalCountablyTightConvSeq`). -/
theorem not_op0407_of_diamond (hD : OrdinalCombinatorics.Diamond) :
    ¬ RudinA9CompactHereditarilyNormalCountablyTightConvSeq := by
  intro hAll
  let X := Fedorchuk.Space hD
  have : CompactSpace X := Fedorchuk.compactSpace
  have : CompletelyNormalSpace X := Fedorchuk.completelyNormalSpace
  have : T2Space X := Fedorchuk.t2Space
  have : HereditarilySeparableSpace X := Fedorchuk.hereditarilySeparableSpace
  have : CountablyTightSpace X := CompactHausdorff.hereditarilySeparable_countablyTight
  have hInf : Infinite X := by
    rw [← not_finite_iff_infinite]
    intro hFin
    have : Countable X := inferInstance
    have hlt : #X < 𝔠 := countable_cardinalityLessThanContinuum
    exact Fedorchuk.not_cardinalityAtMostContinuum
      (CompactHausdorff.cardinalityLessThanContinuum_le hlt)
  exact Fedorchuk.not_hasNontrivialConvergentSequence
    (hAll X hInf inferInstance inferInstance inferInstance inferInstance)

/-- Under `◇`, the square of Ivanov's zero-dimensional compactum witnesses `TBE-OP-1340`. -/
theorem op1340_of_diamond (hD : OrdinalCombinatorics.Diamond) :
    ChZfcBoundary02NotSequentialAndCountTight := by
  let X := IvanovZdSquare.Space hD
  have : CompactSpace X := IvanovZdSquare.compactSpace
  have : T2Space X := IvanovZdSquare.t2Space
  have : CountablyTightSpace X := IvanovZdSquare.countablyTightSpace
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_, inferInstance⟩
  intro hSeq
  have : SequentialSpace X := hSeq
  have : CountablyCompactSpace X := inferInstance
  have : SeqCompactSpace X := inferInstance
  have hInf : Infinite X := by
    rw [← not_finite_iff_infinite]
    intro hFin
    have : Countable X := inferInstance
    have hlt : #X < 𝔠 := countable_cardinalityLessThanContinuum
    exact IvanovZdSquare.not_cardinalityAtMostContinuum
      (CompactHausdorff.cardinalityLessThanContinuum_le hlt)
  exact IvanovZdSquare.not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
      (not_finite_iff_infinite.mpr hInf))

/-- Under `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂`, every compact Hausdorff space of countable tightness is
sequential, refuting `TBE-OP-1340`. -/
theorem not_op1340_of_pfa_tower
    (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ 𝔠 = Cardinal.aleph 2) :
    ¬ ChZfcBoundary02NotSequentialAndCountTight := by
  rintro ⟨X, _tX, hComp, hT2, hNotSeq, hCT⟩
  let := _tX
  have : CompactSpace X := hComp
  have : T2Space X := hT2
  have : CountablyTightSpace X := hCT
  have : WeaklyLocallyCompactSpace X := inferInstance
  have : SequentialSpace X :=
    CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact h.1 h.2.1
  exact hNotSeq inferInstance

/-- Under `◇`, the square of Ivanov's zero-dimensional compactum witnesses `TBE-OP-1342`. -/
theorem op1342_of_diamond (hD : OrdinalCombinatorics.Diamond) :
    ChZfcBoundary04CountTightAndNotSeqCompact := by
  let X := IvanovZdSquare.Space hD
  have : CompactSpace X := IvanovZdSquare.compactSpace
  have : T2Space X := IvanovZdSquare.t2Space
  have : CountablyTightSpace X := IvanovZdSquare.countablyTightSpace
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  intro hSC
  have : SeqCompactSpace X := hSC
  have hInf : Infinite X := by
    rw [← not_finite_iff_infinite]
    intro hFin
    have : Countable X := inferInstance
    have hlt : #X < 𝔠 := countable_cardinalityLessThanContinuum
    exact IvanovZdSquare.not_cardinalityAtMostContinuum
      (CompactHausdorff.cardinalityLessThanContinuum_le hlt)
  exact IvanovZdSquare.not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
      (not_finite_iff_infinite.mpr hInf))

/-- Under `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂`, every compact Hausdorff space of countable tightness is
sequentially compact, refuting `TBE-OP-1342`. -/
theorem not_op1342_of_pfa_tower
    (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ 𝔠 = Cardinal.aleph 2) :
    ¬ ChZfcBoundary04CountTightAndNotSeqCompact := by
  rintro ⟨X, _tX, hComp, hT2, hCT, hNotSC⟩
  let := _tX
  have : CompactSpace X := hComp
  have : T2Space X := hT2
  have : CountablyTightSpace X := hCT
  have : WeaklyLocallyCompactSpace X := inferInstance
  have : SequentialSpace X :=
    CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact h.1 h.2.1
  have : CountablyCompactSpace X := inferInstance
  exact hNotSC inferInstance

private theorem paracompact_of_ch_card_lt_lrc
    {X : Type} [TopologicalSpace X]
    (hCH : continuum.{0} = aleph 1)
    (hlt : #X < 𝔠)
    (hlrc : LocallyRelativelyCompactSpace X) :
    ParacompactSpace X := by
  have : Countable X :=
    SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum hCH hlt
  have : LindelofSpace X := inferInstance
  have : LocallyRelativelyCompactSpace X := hlrc
  have : StronglyParacompactSpace X := SatJ.stronglyParacompact_of_lindelof_lrc
  exact paracompact_of_strong

private theorem vaughan_not_metacompact : ¬ MetacompactSpace VaughanSpace := by
  intro hM
  have : MetacompactSpace VaughanSpace := hM
  have : MetaLindelofSpace VaughanSpace := meta_of_metacompact
  have : CountablyCompactSpace VaughanSpace := VaughanSpace.instCountablyCompactSpace
  have : CompactSpace VaughanSpace := compactSpace_of_meta
  exact VaughanSpace.not_compactSpace inferInstance

/-- `TBE-OP-9381` holds if and only if the continuum hypothesis fails. -/
theorem iff9381 : Curated100Frontier9381 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _tX, hlt, hlrc, hnp⟩ hCH
    let := _tX
    exact hnp (paracompact_of_ch_card_lt_lrc hCH hlt hlrc)
  · intro hNotCH
    have : WeaklyLocallyCompactSpace VaughanSpace := VaughanSpace.instWeaklyLocallyCompactSpace
    have : ZeroDimensionalSpace VaughanSpace := VaughanSpace.instZeroDimensionalSpace
    have : RegularSpace VaughanSpace := inferInstance
    refine ⟨VaughanSpace, inferInstance,
      OrdinalCardinalities.less_of_not_ch OrdinalCardinalityRemainder.vaughan hNotCH,
      LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace, ?_⟩
    intro hP
    have : ParacompactSpace VaughanSpace := hP
    exact vaughan_not_metacompact inferInstance

/-- Independence certificate for `TBE-OP-9381`, transported from `¬ CH`. -/
def independent9381 : Forcing.IndependentOfZFC Curated100Frontier9381 :=
  Forcing.chIndependentOfZFC.neg.congr iff9381.symm

/-- `TBE-OP-9470` holds if and only if the continuum hypothesis fails. -/
theorem iff9470 : Curated100Frontier9470 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _tX, hlt, hlrc, hncp⟩ hCH
    let := _tX
    have : ParacompactSpace X := paracompact_of_ch_card_lt_lrc hCH hlt hlrc
    exact hncp inferInstance
  · intro hNotCH
    have : WeaklyLocallyCompactSpace DeletedTychonoffPlank :=
      DeletedTychonoffPlank.weaklyLocallyCompactSpace
    have : TotallySeparatedSpace DeletedTychonoffPlank :=
      DeletedTychonoffPlank.totallySeparatedSpace
    have : T2Space DeletedTychonoffPlank := inferInstance
    have : RegularSpace DeletedTychonoffPlank := inferInstance
    exact ⟨DeletedTychonoffPlank, inferInstance,
      OrdinalCardinalities.less_of_not_ch OrdinalCardinalities.deletedTychonoff hNotCH,
      LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace,
      DeletedTychonoffPlank.not_countablyParacompactSpace⟩

/-- Independence certificate for `TBE-OP-9470`, transported from `¬ CH`. -/
def independent9470 : Forcing.IndependentOfZFC Curated100Frontier9470 :=
  Forcing.chIndependentOfZFC.neg.congr iff9470.symm

/-- `TBE-OP-10403` holds if and only if the continuum hypothesis fails. -/
theorem iff10403 : Curated100Frontier10403 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _tX, hlt, hlrc, hnm⟩ hCH
    let := _tX
    have : ParacompactSpace X := paracompact_of_ch_card_lt_lrc hCH hlt hlrc
    exact hnm inferInstance
  · intro hNotCH
    have : WeaklyLocallyCompactSpace VaughanSpace := VaughanSpace.instWeaklyLocallyCompactSpace
    have : ZeroDimensionalSpace VaughanSpace := VaughanSpace.instZeroDimensionalSpace
    have : RegularSpace VaughanSpace := inferInstance
    exact ⟨VaughanSpace, inferInstance,
      OrdinalCardinalities.less_of_not_ch OrdinalCardinalityRemainder.vaughan hNotCH,
      LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace,
      vaughan_not_metacompact⟩

/-- Independence certificate for `TBE-OP-10403`, transported from `¬ CH`. -/
def independent10403 : Forcing.IndependentOfZFC Curated100Frontier10403 :=
  Forcing.chIndependentOfZFC.neg.congr iff10403.symm

end TopologyByExample.OpenProblems.Solutions.QueryEngineIndependence
