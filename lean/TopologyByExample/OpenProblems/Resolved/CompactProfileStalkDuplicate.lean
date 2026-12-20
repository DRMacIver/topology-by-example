/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness

/-!
# Stalk duplication for compact Hausdorff profiles 5865 and 5866

A nontrivial connected component of the disconnected witness inherits complete
normality, countable tightness and the size bound. It has no nontrivial convergent
sequence, so it is uncountable. Attach a copy of this component at every one of
its points. The punctured copies form an uncountable disjoint family of open sets.
Conversely, one isolated point suffices to disconnect a connected witness.

The component and isolated point arguments adapt Evgenii Pavlov's
`CompactProfilePointedCone` and `CompactProfileComponent`, written by Codex under
his direction. This file was written by Codex (OpenAI's AI model) working under
the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactProfileStalkDuplicate

open CompactHausdorff CompactProfiles

/-- The connected and disconnected compact Hausdorff profiles are equivalent in ZFC. -/
public theorem op5866_iff_op5865 :
    CompactProfile0011000000100000010000000001 ↔
      CompactProfile0011000000100000010000000000 := by
  constructor
  · rintro ⟨X, t, hc, ht, hcard, hcc, hct, hs, hn, hp⟩
    have hns : ¬ Subsingleton X := by
      intro h
      exact hcc fun S _ _ ↦ S.toFinite.countable
    have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hns
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
      cardinalityAtMostContinuum_sum_iff.mpr ⟨hcard, mk_le_aleph0.trans aleph0_le_continuum⟩,
      fun h ↦ hcc (ccc_sum_iff.mp h).1, countablyTightSpace_sum_iff.mpr
        ⟨hct, sequential_countablyTight⟩, ?_, completelyNormalSpace_sum_iff.mpr ⟨hn, inferInstance⟩,
      ?_, not_preconnectedSpace_sum⟩
    · exact fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hs
        finite_not_hasNontrivialConvergentSequence
    · intro h
      have := (zeroDimensionalSpace_sum_iff.mp h).1
      exact hns subsingleton_of_preconnected_totallyDisconnected
  · rintro ⟨X, t, hc, ht, hcard, -, hct, hs, hn, hz, -⟩
    have htd : ¬ TotallyDisconnectedSpace X := fun _ ↦ hz inferInstance
    obtain ⟨x, hx⟩ := not_forall.mp (mt
      totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr htd)
    let C := connectedComponent x
    let p : C := ⟨x, mem_connectedComponent⟩
    have : Nontrivial C := (Set.not_subsingleton_iff.mp hx).coe_sort
    have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
    have : PreconnectedSpace C :=
      isPreconnected_iff_preconnectedSpace.mp isConnected_connectedComponent.isPreconnected
    have : CountablyTightSpace C := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
    have hseq : ¬ HasNontrivialConvergentSequence C := by
      rintro ⟨⟨f, y, hi, hy⟩⟩
      exact hs ⟨⟨Subtype.val ∘ f, y.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto y).comp hy⟩⟩
    have hunc : ¬ (univ : Set C).Countable := by
      intro h
      have : Countable C := countable_univ_iff.mp h
      have : SeqCompactSpace C := seqCompactSpace_of_compactSpace_of_countable
      have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hseq
      exact not_subsingleton C subsingleton_of_preconnected_totallyDisconnected
    obtain ⟨q, hq⟩ := exists_ne p
    refine ⟨StalkDuplicate C univ C p, inferInstance, StalkDuplicate.compactSpace,
      StalkDuplicate.t2Space, ?_, StalkDuplicate.not_ccc hunc hq,
      StalkDuplicate.countablyTightSpace,
      StalkDuplicate.not_hasNontrivialConvergentSequence hseq hseq,
      StalkDuplicate.completelyNormalSpace, StalkDuplicate.preconnectedSpace⟩
    have hC : #C ≤ 𝔠 := (mk_le_of_injective Subtype.val_injective).trans hcard
    unfold StalkDuplicate
    exact cardinalityAtMostContinuum_sum_iff.mpr ⟨hC, cardinalityAtMostContinuum_prod
      ((mk_le_of_injective Subtype.val_injective).trans hC)
      ((mk_le_of_injective Subtype.val_injective).trans hC)⟩

assert_standard_axioms op5866_iff_op5865

end TopologyByExample.OpenProblems.Solutions.CompactProfileStalkDuplicate
