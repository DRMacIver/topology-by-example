/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.SparseTwin001
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Theorems.TinyBundle004
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Local compactness and separability under Martin's axiom

Apply the compact separability theorem to closures of relatively compact open sets.
The countable chain condition suffices to pass from local to global separability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The closure of an open set in a ccc space satisfies the countable chain condition. -/
theorem ccc_closure_of_isOpen {U : Set X} (hU : IsOpen U)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (closure U)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S ho hd
  have hV := ccc_of_isOpenEmbedding hU.isOpenEmbedding_subtypeVal hccc
  have h : U ⊆ closure U := subset_closure
  have hr : DenseRange (inclusion h) := (denseRange_inclusion_iff h).mpr subset_rfl
  refine (countable_setOf_preimage_nonempty_of_ccc (continuous_inclusion h) hV
    (fun s hs ↦ (ho s hs).1) hd).mono fun s hs ↦ ?_
  exact ⟨hs, hr.exists_mem_open (ho s hs).1 (ho s hs).2⟩

/-- Under MA at the first uncountable cardinal, every countably tight locally compact
Hausdorff ccc space is separable. -/
theorem maAlephOne_locallyCompact_t2_ccc_countablyTight_separable
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    [LocallyCompactSpace X] [T2Space X] [CountablyTightSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  by_contra hns
  obtain ⟨O, ho, ⟨x, hx⟩, hn⟩ := exists_open_nowhere_separable_of_ccc hccc hns
  obtain ⟨K, hk, hxk, hko⟩ := exists_compact_subset ho hx
  have hc := hk.of_isClosed_subset isClosed_closure
    (closure_minimal interior_subset hk.isClosed)
  have : CompactSpace (closure (interior K)) := isCompact_iff_compactSpace.mp hc
  have : CountablyTightSpace (closure (interior K)) :=
    CompactHausdorff.countablyTightSpace_of_embedding IsEmbedding.subtypeVal
  have : SeparableSpace (closure (interior K)) :=
    CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
      (ccc_closure_of_isOpen isOpen_interior hccc) hMA
  apply hn _ (interior_subset.trans hko) isOpen_interior ⟨x, hxk⟩
  exact (isOpen_interior.isOpenMap_inclusion subset_closure).separableSpace_of_injective
    (inclusion_injective _)

end TopologyByExample
