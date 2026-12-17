/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin085

/-!
# Two witnesses under Jensen's diamond

The Ostaszewski space and its one-point compactification give the consistency
directions below. We use the construction in `Spaces.CompactHausdorffOstaszewski`.
The space itself is locally countable, as seen from the countable open initial
segments. Its compactification has countable tightness but fails sequentiality
at infinity. The forcing certificate for all these implications is
`Forcing.diamondIndependentOfZFC`. These are one-sided results only.

This file was written by Codex (OpenAI GPT-6) under Evgenii Pavlov's direction.
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.DiamondExamples

open Ostaszewski OrdinalCombinatorics

private theorem uncountable (h : Diamond) : ¬ Countable (OstaszewskiSpace h) := by
  intro _
  have hle : #(OstaszewskiSpace h) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [cardinal_ostaszewskiSpace h] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

private theorem not_para (h : Diamond) : ¬ ParacompactSpace (OstaszewskiSpace h) := by
  intro _
  exact not_compactSpace_ostaszewskiSpace h
    compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- TBE-OP-0132. Use the original ordinal layers before transporting the topology. -/
public theorem op0132 (h : Diamond) : SetTheoreticFlagship.NyikosChOstaszewskiSpace := by
  intro _
  let D := chosenDiamondData h
  refine ⟨RawSpace D, inferInstance, inferInstance, inferInstance, inferInstance,
    not_compactSpace_rawSpace D, ?_, ?_⟩
  · intro x
    obtain ⟨γ, hγ⟩ := Conj3ScatteredNormalZD.exists_bound_below_of_countable
      (Set.countable_singleton x)
    exact ⟨CHScattered.belowOf (unitStageData D) γ,
      CHScattered.isOpen_belowOf (unitStageData D) γ, hγ (mem_singleton x),
      Conj3ScatteredNormalZD.countable_below γ⟩
  · intro U ho
    rcases countable_or_tail_subset_of_isClosed D ho.isClosed_compl with hc | ⟨γ, hγ⟩
    · exact Or.inr hc
    · exact Or.inl ((Conj3ScatteredNormalZD.countable_below γ).mono (compl_subset_compl.mp hγ))

/-- TBE-OP-0185. An uncountable separable scattered T₅ space. -/
public theorem op0185 (h : Diamond) :
    PearlTopologyProceedings1.PearlNewClassicNyikosSepUncountScatteredT5Zfc :=
  ⟨OstaszewskiSpace h, inferInstance, T5Space.mk,
    CompactHausdorff.hereditarilySeparable_separable, uncountable h, inferInstance⟩

/-- TBE-OP-0369. Hereditary separability gives both separability and countable tightness. -/
public theorem op0369 (h : Diamond) :
    PearlTopologyProceedings1.PearlClassic6SepCountablyCompactCtNoncompactZfc :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.hereditarilySeparable_separable, inferInstance,
    CompactHausdorff.hereditarilySeparable_countablyTight, not_compactSpace_ostaszewskiSpace h⟩

/-- TBE-OP-0552. The same witness is first countable. -/
public theorem op0552 (h : Diamond) : SetTheoreticFlagship.NyikosBEqDSeparableFcCcNoncompact :=
  fun _ ↦ ⟨OstaszewskiSpace h, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.hereditarilySeparable_separable, inferInstance, inferInstance,
    not_compactSpace_ostaszewskiSpace h⟩

/-- TBE-OP-0378. The asserted compactness fails, even for a locally countable space. -/
public theorem op0378 (h : Diamond) :
    ¬ SetTheoreticFlagship.NyikosChPerfectlyNormalCountablyCompact :=
  fun H ↦ not_compactSpace_ostaszewskiSpace h
    (H.2 (OstaszewskiSpace h) inferInstance inferInstance inferInstance)

/-- TBE-OP-0557. Paracompactness together with countable compactness would imply compactness. -/
public theorem op0557 (h : Diamond) :
    SetTheoreticFlagship.WatsonPerfectlyNormalLocallyCompactNonparacompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance, inferInstance, inferInstance, not_para h⟩

/-- TBE-OP-0744. This hereditarily separable T₅ space is not Lindelöf. -/
public theorem op0744 (h : Diamond) :
    ¬ PearlTopologyProceedings1.PearlNewClassicNyikosCardIneqNoT5SSpaces := by
  intro H
  have : LindelofSpace (OstaszewskiSpace h) :=
    H.2 (OstaszewskiSpace h) T5Space.mk inferInstance
  exact not_para h paracompactSpace_of_regularSpace_of_lindelofSpace

/-- TBE-OP-0959. A pseudocompact realcompact space would be compact. -/
public theorem op0959 (h : Diamond) :
    Opit2Ch18To37.BlairPerfectlyNormalNonRealcompactSmallCardZfc := by
  refine ⟨OstaszewskiSpace h, inferInstance, inferInstance, inferInstance,
    (cardinal_ostaszewskiSpace h).le.trans Cardinal.aleph_one_le_continuum, ?_⟩
  rintro ⟨_, ι, e, he⟩
  have : RealcompactSpace (OstaszewskiSpace h) := RealcompactSpace.of_isClosedEmbedding he
  exact not_compactSpace_ostaszewskiSpace h RealcompactSpace.compactSpace

/-- TBE-OP-0048. The compactification gives the witness under diamond. -/
public theorem op0048 (h : Diamond) :
    PearlTopologyProceedings1.PearlClassic6ChImpliesCompactCtNonSequential :=
  fun _ ↦ ⟨OstaszewskiCompact h, inferInstance, compactSpace_ostaszewskiCompact h,
    t2Space_ostaszewskiCompact h, countablyTightSpace_ostaszewskiCompact h,
    not_sequentialSpace_ostaszewskiCompact h⟩

/-- TBE-OP-0190. The universal sequentiality assertion fails already for a compact space. -/
public theorem op0190 (h : Diamond) :
    ¬ SpmAndArxivSurveys.DowEisworthConsistentCountablyCompactCountablyTightSequential := by
  intro H
  have := t2Space_ostaszewskiCompact h
  have := seqCompactSpace_ostaszewskiCompact h
  exact not_sequentialSpace_ostaszewskiCompact h
    (H (OstaszewskiCompact h) inferInstance (countablyTightSpace_ostaszewskiCompact h))

/-- TBE-OP-4911. Complete normality and the countable chain condition coexist with failure of
perfect normality. -/
public theorem op4911 (h : Diamond) :
    FrontierMined.CompactHausdorffFrontierCccT5NotPerfectlyNormal :=
  ⟨OstaszewskiCompact h, inferInstance, compactSpace_ostaszewskiCompact h,
    t2Space_ostaszewskiCompact h, ccc_ostaszewskiCompact h,
    completelyNormalSpace_ostaszewskiCompact h, not_perfectlyNormalSpace_ostaszewskiCompact h⟩

/-- TBE-OP-4997. The same example is hereditarily separable. -/
public theorem op4997 (h : Diamond) :
    FrontierMined.CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable :=
  ⟨OstaszewskiCompact h, inferInstance, compactSpace_ostaszewskiCompact h,
    hereditarilySeparableSpace_ostaszewskiCompact h, not_perfectlyNormalSpace_ostaszewskiCompact h,
    t2Space_ostaszewskiCompact h⟩

end TopologyByExample.OpenProblems.Solutions.DiamondExamples
