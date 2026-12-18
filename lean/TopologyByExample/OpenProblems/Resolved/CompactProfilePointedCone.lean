/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# A pointed cone reduction for compact Hausdorff profiles 5862 and 5863

An ordinary cone would introduce convergent sequences. Instead take a nontrivial
connected component C of the witness X, choose p in C, and collapse X × {p} in X × C.
The quotient consists of copies of C meeting at the apex. The projection to C
controls convergence there. A slice at another point of C embeds X, and disjoint
open sets of X lift to disjoint open bands away from the apex.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactProfilePointedCone

open CompactHausdorff CompactProfiles

/-- The connected and disconnected variants have equivalent existence statements in ZFC. -/
public theorem op5863_iff_op5862 :
    CompactProfile0011000000100000000000000001 ↔
      CompactProfile0011000000100000000000000000 := by
  constructor
  · rintro ⟨X, t, hc, ht, hcard, hcc, hct, hs, hn, hp⟩
    have hns : ¬ Subsingleton X := fun _ ↦ hn inferInstance
    have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hns
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance,
      cardinalityAtMostContinuum_sum_iff.mpr ⟨hcard, mk_le_aleph0.trans aleph0_le_continuum⟩,
      fun h ↦ hcc (ccc_sum_iff.mp h).1, countablyTightSpace_sum_iff.mpr
        ⟨hct, sequential_countablyTight⟩, ?_, fun h ↦ hn (completelyNormalSpace_sum_iff.mp h).1,
      ?_, not_preconnectedSpace_sum⟩
    · exact fun h ↦ (hasNontrivialConvergentSequence_sum_iff.mp h).elim hs
        finite_not_hasNontrivialConvergentSequence
    · intro h
      have := (zeroDimensionalSpace_sum_iff.mp h).1
      exact hns subsingleton_of_preconnected_totallyDisconnected
  · rintro ⟨X, t, hc, ht, hcard, hcc, hct, hs, hn, hz, -⟩
    have htd : ¬ TotallyDisconnectedSpace X := fun _ ↦ hz inferInstance
    obtain ⟨x, hx⟩ := not_forall.mp (mt
      totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr htd)
    let C := connectedComponent x
    let p : C := ⟨x, mem_connectedComponent⟩
    have : Nonempty X := ⟨x⟩
    have : Nontrivial C := (Set.not_subsingleton_iff.mp hx).coe_sort
    have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
    have : PreconnectedSpace C :=
      isPreconnected_iff_preconnectedSpace.mp isConnected_connectedComponent.isPreconnected
    have : CountablyTightSpace C := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
    have hseq : ¬ HasNontrivialConvergentSequence C := by
      rintro ⟨⟨f, y, hi, hy⟩⟩
      exact hs ⟨⟨Subtype.val ∘ f, y.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto y).comp hy⟩⟩
    obtain ⟨q, hq⟩ := exists_ne p
    refine ⟨PointedCone X C p, inferInstance, PointedCone.compactSpace,
      PointedCone.t2Space, ?_, PointedCone.not_ccc_left hcc q hq,
      PointedCone.countablyTightSpace, PointedCone.not_hasNontrivialConvergentSequence hs hseq,
      ?_, PointedCone.preconnectedSpace⟩
    · exact (mk_le_of_surjective PointedCone.quot_surjective).trans
        (cardinalityAtMostContinuum_prod hcard ((mk_le_of_injective
          Subtype.val_injective).trans hcard))
    · intro h
      exact hn (PointedCone.isEmbedding_slice (X := X) q hq).isInducing.completelyNormalSpace

assert_standard_axioms op5863_iff_op5862

end TopologyByExample.OpenProblems.Solutions.CompactProfilePointedCone
