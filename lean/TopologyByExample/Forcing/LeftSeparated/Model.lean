/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.Lemma
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC
public import TopologyByExample.Forcing.Sequence.Binary

/-!
# A model of GCH with small neighbourhood bases

Forcing over a model of GCH gives a countable transitive model of GCH which satisfies both
principles.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-!
## Part 4: Single-CTM Relative Consistency of `ZFC + GCH + Bucket D Witnesses`
-/

section BucketDConsistency

/-- Main Bucket D Consistency Theorem (CTM level): There exists a countable transitive model `M`
of `ZFC + GCH` simultaneously containing both a `BucketD1Witness` and a `BucketD2Witness`. -/
theorem exists_ctm_gch_bucketD :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsBucketD1WitnessIn M.carrier ∧
      ExistsBucketD2WitnessIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := bucketDPoset M₀.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M₁ := M₀.extend poset hG
  have : TransitiveModel M₁.carrier := M₁.model
  have hClosed := bucketDPoset_countablyClosed (M := M₀.carrier)
  have hCC := bucketDPoset_aleph2_cc (M := M₀.carrier) hGCH₀
  have hSize := bucketDPoset_P_size (M := M₀.carrier) hGCH₀
  have hGCH₁ : GCHIn M₁.carrier :=
    countablyClosed_aleph2CC_small_preserves_gchIn M₀ poset hGCH₀ hClosed hCC hSize hG
  obtain ⟨B1G, hB1M, hB1Base, hB1Inc, _, _⟩ := genericBucketDBase_spec M₀ hGCH₀ hG true
  obtain ⟨B2G, hB2M, hB2Base, hB2Inc, _, hB2CD⟩ := genericBucketDBase_spec M₀ hGCH₀ hG false
  have hB1Cell : HasBasicCellularityAleph1In M₁.carrier B1G :=
    genericBucketDBase_cellularity M₀ hGCH₀ hG true hB1Inc
  have hB2Cell : HasBasicCellularityAleph1In M₁.carrier B2G :=
    genericBucketDBase_cellularity M₀ hGCH₀ hG false hB2Inc
  have hB1Lind : HasBasicLindelofAleph1In M₁.carrier B1G :=
    genericBucketDBase1_lindelof M₀ hGCH₀ hG hB1Base.2.1 hB1Inc
  exact ⟨M₁, hGCH₁, ⟨B1G, hB1M, hB1Base, hB1Cell, hB1Lind⟩,
    ⟨B2G, hB2M, hB2Base, hB2Cell, hB2CD rfl⟩⟩

/-- First-order sentence form: there exists a countable transitive model `M` of `ZFC` satisfying
the closed sentence `gchSentence ∧ (existsBucketD1Sentence ∧ existsBucketD2Sentence)`. -/
theorem exists_ctm_satisfies_gch_and_bucketD :
    ∃ M : CTM.{u}, Satisfies M.carrier
      (gchSentence.and (existsBucketD1Sentence.and existsBucketD2Sentence)) := by
  obtain ⟨M, hGCH, hD1, hD2⟩ := exists_ctm_gch_bucketD.{u}
  have : TransitiveModel M.carrier := M.model
  refine ⟨M, ?_⟩
  simp only [Satisfies, Realize]
  exact ⟨(satisfies_gchSentence_iff (M := M.carrier)).mpr hGCH,
    (satisfies_existsBucketD1Sentence_iff (M := M.carrier)).mpr hD1,
    (satisfies_existsBucketD2Sentence_iff (M := M.carrier)).mpr hD2⟩

end BucketDConsistency

end TopologyByExample.Forcing
