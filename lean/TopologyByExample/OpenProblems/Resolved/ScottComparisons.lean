/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Operators.SparseTwin002
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Comparing existence questions for Scott dcpos

One disjoint sum and three applications of the closed extension relate the eight
classes left by the compactness and Baire equivalences. The implications compare
existence statements. They do not decide any of the eight questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.ScottComparisons

open DomainProfiles

/-- From TBE-OP-6112 to TBE-OP-6110. A discrete summand destroys second countability. -/
theorem dropSecondCountability :
    DomainProfile00001000100000010000110 → DomainProfile00001000100000010000100 := by
  rintro ⟨X, _, _, _, hw, _, hk, hn, _, _, hb, ht, hu, _⟩
  let Y := WithDiscreteTopology ℝ
  have : DSpace Y := dSpace_of_t1Space
  have : BSpace Y := bSpace_of_alexandrovDiscrete
  have : CSpace Y := cSpace_of_bSpace
  have : ScottTopologySpace Y := scottTopologySpace_of_cSpace_of_dSpace
  have : CoherentSpace Y := ⟨fun _ _ h _ h' _ ↦ h.inter_right h'.isClosed⟩
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    fun h ↦ hw (wellFilteredSpace_sum_iff.mp h).1, inferInstance,
    fun h ↦ hk (coreCompactSpace_sum_iff.mp h).1,
    fun _ ↦ hn (IsClosedEmbedding.inl (Y := Y)).compactSpace,
    inferInstance, inferInstance, ?_, fun _ ↦ hb (IsOpenEmbedding.inl (Y := Y)).baireSpace,
    fun h ↦ ht (tdSpace_sum_iff.mp h).1, fun h ↦ hu (countable_sum_iff.mp h).1⟩
  intro h
  have : SecondCountableTopology Y := (IsEmbedding.inr (X := X)).secondCountableTopology
  exact DiscreteReals.not_lindelofSpace inferInstance

/-- From TBE-OP-6118 to TBE-OP-6119. Preserve the gap between core and local compactness. -/
theorem baireCoreCompact :
    DomainProfile00001000100100010000000 → DomainProfile00001000100100010000001 := by
  rintro ⟨X, _, _, _, _, _, hn, hl, _, hf, -, ht, hu, hs, hw⟩
  exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance,
    ClosedExtension.scottTopologySpace_of_dSpace, inferInstance,
    mt ClosedExtension.compactSpace_iff.mp hn, mt ClosedExtension.locallyCompactSpace_iff.mp hl,
    inferInstance, mt ClosedExtension.firstCountableTopology_iff.mp hf, inferInstance,
    mt ClosedExtension.tdSpace_iff.mp ht, mt ClosedExtension.countable_iff.mp hu,
    mt ClosedExtension.secondCountableTopology_iff.mp hs,
    mt ClosedExtension.wellFilteredSpace_iff.mp hw⟩

/-- From TBE-OP-6120 to TBE-OP-6121. Preserve first countability and failure of coherence. -/
theorem baireFirstCountable :
    DomainProfile00001000100101000000100 → DomainProfile00001000100101000000101 := by
  rintro ⟨X, _, _, _, _, hn, _, hc, _, -, ht, hu, hs, hw, hr⟩
  exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance,
    mt ClosedExtension.wellFilteredSpace_iff.mp hw, ClosedExtension.scottTopologySpace_of_dSpace,
    mt ClosedExtension.compactSpace_iff.mp hn, inferInstance,
    mt ClosedExtension.coherentSpace_iff.mp hc, inferInstance, inferInstance,
    mt ClosedExtension.tdSpace_iff.mp ht, mt ClosedExtension.countable_iff.mp hu,
    mt ClosedExtension.secondCountableTopology_iff.mp hs, mt ClosedExtension.soberSpace_iff.mp hr⟩

/-- From TBE-OP-6166 to TBE-OP-6167. Preserve coherence and failure of first countability. -/
theorem baireCoherent :
    DomainProfile00001000100101010000000 → DomainProfile00001000100101010000001 := by
  rintro ⟨X, _, _, _, _, _, _, hr, hf, hn, -⟩
  exact ⟨ClosedExtension X, inferInstance, inferInstance,
    ClosedExtension.scottTopologySpace_of_dSpace,
    inferInstance, inferInstance, inferInstance, mt ClosedExtension.soberSpace_iff.mp hr,
    mt ClosedExtension.firstCountableTopology_iff.mp hf,
    mt ClosedExtension.compactSpace_iff.mp hn, inferInstance⟩

end TopologyByExample.OpenProblems.ScottComparisons
