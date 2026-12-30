/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Resolved.TightModel.Remainder
import TopologyByExample.OpenProblems.Resolved.SpreadLindelof
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.TinyBundle025
import TopologyByExample.Theorems.UniverseProperties.CompactNeighbourhoods

/-!
# Watson's Problem 20 in a Souslin tree extension

We derive the negative consistency direction of Larson–Tall and Dow–Tall from
the principles used for TBE-OP-4913. Countable spread controls countably compact
closed subspaces. Hence the one-point compactification is countably tight,
and the hereditary paracompactness theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0557

open TightReflection

variable {X : Type} [TopologicalSpace X] [T2Space X] [PerfectlyNormalSpace X]
  [LocallyCompactSpace X]

private theorem compact [CountablyCompactSpace X] (h : SmallInputs) : CompactSpace X := by
  have : CountableSpread X := CompactNeighbourhoods.countableSpread
  have : CountableSpread (OnePoint X) := by
    refine ⟨fun D hd ↦ ?_⟩
    have hc := CountableSpread.out _ (hd.preimage continuous_coe.continuousOn coe_injective)
    refine ((hc.image ((↑) : X → OnePoint X)).insert ∞).mono fun y hy ↦ ?_
    induction y using OnePoint.rec with
    | infty => exact mem_insert _ _
    | coe x => exact Or.inr ⟨x, hy, rfl⟩
  have : HereditarilyLindelofSpace (OnePoint X) :=
    SpreadLindelof.hereditarilyLindelof h.2.1 h.2.2 h.1.1 h.1.2.1
  have : HereditarilyLindelofSpace X := Factors.hereditarilyLindelof isOpenEmbedding_coe.isEmbedding
  exact LindelofSpace.compactSpace

private theorem tight (h : SmallInputs) : CountablyTightSpace (OnePoint X) := by
  have : FirstCountableTopology X :=
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have ht : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  refine countablyTightSpace_onePoint_iff.mpr fun S hs ↦ ?_
  have hcc : IsCountablyCompact (closure S) := by
    apply IsCountablyCompact.of_seq_clusterPt
    intro u hu
    choose C hc hc' he using fun n : {i | u i ∈ closure S} ↦ ht.out _ _ n.property
    let T := ⋃ i, C i
    have hk := hs T (iUnion_subset hc) (countable_iUnion hc')
    have hu' : ∀ᶠ i in atTop, u i ∈ closure T :=
      hu.mono fun i hi ↦ closure_mono (subset_iUnion C ⟨i, hi⟩) (he _)
    obtain ⟨x, hx, hx'⟩ := hk.isCountablyCompact.seq_clusterPt u hu'
    exact ⟨x, closure_mono (iUnion_subset hc) hx, hx'⟩
  have : CountablyCompactSpace (closure S) := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  have : LocallyCompactSpace (closure S) := isClosed_closure.locallyCompactSpace
  exact isCompact_iff_compactSpace.mpr (compact h)

/-- In the model for TBE-OP-4913 every locally compact perfectly normal Hausdorff
space is paracompact (TBE-OP-0557). -/
public theorem disproved (h : TreeArithmetic ∧ P22 ∧ SmallPPI ∧ HigherDiamond) :
    ¬ SetTheoreticFlagship.WatsonPerfectlyNormalLocallyCompactNonparacompact := by
  rintro ⟨X, t, ht, hp, hl, hn⟩
  have hi := iteration_of_remainder h
  have : CountablyTightSpace (OnePoint X) := tight hi.1
  have : CompletelyNormalSpace (OnePoint X) := completelyNormalSpace_onePoint
  exact CompactHausdorff.onePoint_not_hereditarilyParacompact_of_not_paracompact hn
    (hereditary_iteration hi)

end TopologyByExample.OpenProblems.Resolved.TbeOp0557
