/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness

/-!
# Duplicating small compacta without convergent sequences

The isolated copy in an Alexandroff duplicate supplies an uncountable
cellular family. The duplicate inherits countable tightness and complete
normality and has exactly the same zero-dimensionality as the original
space. The projection has finite fibres, so the duplicate still has no
injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

open CompactHausdorff EfimovDiversity

/-- Pass from a hereditarily separable small compactum without convergent
sequences to one failing the countable chain condition, preserving complete
normality, countable tightness and the zero-dimensionality test. -/
public theorem small_compact_duplicate {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [CompletelyNormalSpace X] [HereditarilySeparableSpace X]
    (hc : #X ≤ 𝔠) (ht : ¬ SeqCompactSpace X) (hn : ¬ HasNontrivialConvergentSequence X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ T2Space Y ∧ #Y ≤ 𝔠 ∧
      (¬∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ CountablyTightSpace Y ∧ ¬ HasNontrivialConvergentSequence Y ∧
      CompletelyNormalSpace Y ∧ (ZeroDimensionalSpace Y ↔ ZeroDimensionalSpace X) ∧
      ¬ PreconnectedSpace Y := by
  have hu : ¬ (univ : Set X).Countable := by
    intro h
    have := countable_univ_iff.mp h
    exact ht seqCompactSpace_of_compactSpace_of_countable
  have := hereditarilySeparable_countablyTight (X := X)
  refine ⟨PartialDuplicate X univ, inferInstance, compactSpace_partialDuplicate _,
    t2Space_partialDuplicate _, ?_, not_countableChainCondition_partialDuplicate hu,
    countablyTightSpace_partialDuplicate _,
    not_hasNontrivialConvergentSequence_partialDuplicate _ hn,
    completelyNormalSpace_partialDuplicate _, ?_, not_preconnectedSpace_partialDuplicate ?_⟩
  · exact (mk_le_of_injective Subtype.val_injective).trans
      (cardinalityAtMostContinuum_prod hc (mk_le_aleph0.trans aleph0_le_continuum) (B := Bool))
  · exact ⟨fun _ ↦ zeroDimensionalSpace_of_isInducing (isEmbedding_innerPartial univ).isInducing,
      fun _ ↦ zeroDimensionalSpace_partialDuplicate _⟩
  · exact not_not.mp fun h ↦ hu (not_nonempty_iff_eq_empty.mp h ▸ countable_empty)

end TopologyByExample
