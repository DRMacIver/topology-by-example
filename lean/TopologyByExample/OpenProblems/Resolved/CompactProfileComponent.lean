/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# A component reduction for compact Hausdorff profiles 5933 and 5934

A compact Hausdorff space which is not zero-dimensional has a nonsingleton
connected component. The component inherits the size bound, complete normality,
hereditary separability and the absence of nontrivial convergent sequences.
It is infinite by connectedness, so it cannot be sequentially compact.

Conversely a connected witness for 5934 has more than one point.
Adjoining one isolated point gives the disconnected witness for 5933.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactProfileComponent

open CompactHausdorff CompactProfiles

/-- The two existence statements are equivalent in ZFC. -/
public theorem op5934_iff_op5933 :
    CompactProfile0011011000100000011000000001 ↔
      CompactProfile0011011000100000011000000000 := by
  constructor
  · rintro ⟨X, t, hc, ht, hcard, hq, hs, hn, hh, hp⟩
    have hns : ¬ Subsingleton X := by
      intro h
      apply hq
      rw [seqCompactSpace_iff]
      intro f _
      refine ⟨f 0, mem_univ _, id, strictMono_id, ?_⟩
      rw [show f ∘ id = fun _ ↦ f 0 from funext fun _ ↦ h.elim _ _]
      exact tendsto_const_nhds
    have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hns
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
      cardinalityAtMostContinuum_sum_iff.mpr ⟨hcard, mk_le_aleph0.trans aleph0_le_continuum⟩,
      ?_, completelyNormalSpace_sum_iff.mpr ⟨hn, inferInstance⟩,
      hereditarilySeparableSpace_sum_iff.mpr ⟨hh, countable_hereditarilySeparable⟩,
      ?_, not_preconnectedSpace_sum⟩
    · exact fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hs
        finite_not_hasNontrivialConvergentSequence
    · intro h
      have := (zeroDimensionalSpace_sum_iff.mp h).1
      exact hns subsingleton_of_preconnected_totallyDisconnected
  · rintro ⟨X, t, hc, ht, hcard, hs, hn, hh, hz, -⟩
    have htd : ¬ TotallyDisconnectedSpace X := fun _ ↦ hz inferInstance
    obtain ⟨x, hx⟩ := not_forall.mp (mt
      totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr htd)
    let C := connectedComponent x
    have hnt : Nontrivial C := (Set.not_subsingleton_iff.mp hx).coe_sort
    have hp : PreconnectedSpace C :=
      isPreconnected_iff_preconnectedSpace.mp isConnected_connectedComponent.isPreconnected
    have hseq : ¬ HasNontrivialConvergentSequence C := by
      rintro ⟨⟨f, y, hi, hy⟩⟩
      exact hs ⟨⟨Subtype.val ∘ f, y.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto y).comp hy⟩⟩
    refine ⟨C, inferInstance, isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact,
      inferInstance, (mk_le_of_injective Subtype.val_injective).trans hcard,
      ?_, hseq, inferInstance, ⟨fun s ↦ ?_⟩, hp⟩
    · intro hq
      have := finite_of_seqCompact_not_hasNontrivialConvergentSequence hseq
      exact not_subsingleton C subsingleton_of_preconnected_totallyDisconnected
    · exact (Homeomorph.separableSpace_iff (IsEmbedding.subtypeVal.homeomorphImage s)).mpr
        (hh.out _)

assert_standard_axioms op5934_iff_op5933

end TopologyByExample.OpenProblems.Solutions.CompactProfileComponent
