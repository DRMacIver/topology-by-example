/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactSequence
public import TopologyByExample.Theorems.AlphaCompactFirst
public import TopologyByExample.Theorems.AlphaTypeThreeSelection
public import TopologyByExample.Theorems.AlphaMonotoneLocal
public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.NodecSequences
import all TopologyByExample.Theorems.CompactSequenceTests
import TopologyByExample.Theorems.TinyBundle015

/-!
# Sequentially compact one-point compactifications

Each hypothesis supplies sequential compactness on every closed compact
subspace. Separation of points of the compactification is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X]

/-- A common criterion in terms of the Lindelöf property on compact subspaces. -/
theorem seqCompact_of_compactHL (h : ∀ K : Set X, IsCompact K → HereditarilyLindelofSpace K) :
    SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have := h K hk
  have := isCompact_iff_compactSpace.mp hk
  exact SequenceLimits.compactHL

/-- Three sources of hereditary Lindelöfness on compact subsets. -/
theorem seqCompact_of_lindelof
    (h : SigmaLocallyFiniteNetwork X ∨ GDeltaSpace X ∨ CompactSetsCountable X) :
    SeqCompactSpace (OnePoint X) := by
  refine seqCompact_of_compactHL fun K hk ↦ ⟨fun s _ ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.isLindelof_iff]
  exact Alpha.compactHL (.inr h) K hk _ (image_subset_iff.mpr fun x _ ↦ x.property)

/-- Countable closed pseudocharacter gives first countability on compacta. -/
theorem seqCompact_of_closed_points (h : CountableClosedPseudocharacter X) :
    SeqCompactSpace (OnePoint X) := by
  have := h.t2
  have : CompactTests.KOneHausdorff X := CompactTests.t2_k1h
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have := Alpha.first_on_compact (.inl h.gdeltaPoints) K hk
  have := isCompact_iff_compactSpace.mp hk
  infer_instance

/-- Hereditary paracompactness suffices. -/
theorem seqCompact_hp [HereditarilyParacompactSpace X] : SeqCompactSpace (OnePoint X) :=
  seqCompact_iff.mpr fun K _ hk ↦ (CompactSequenceTests.seq_iff_hp K).mp hk

/-- Use monotone normality on the compact tests. -/
theorem seqCompact_monotone [MonotonicallyNormalSpace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : MonotonicallyNormalSpace K := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have := isCompact_iff_compactSpace.mp hk
  exact AlphaMonotone.seqCompact

/-- A compact hereditarily realcompact space is Fréchet–Urysohn. -/
theorem seqCompact_real [HereditarilyRealcompactSpace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : HereditarilyRealcompactSpace K := hereditaryRealcompact_of_embedding IsEmbedding.subtypeVal
  have := isCompact_iff_compactSpace.mp hk
  have : FrechetUrysohnSpace K := Alpha.frechet_of_realcompact_type fun y ↦
    ⟨univ, mem_univ y, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩
  infer_instance

/-- P-spaces have sequentially compact compact subspaces. -/
theorem seqCompact_p [PSpace X] : SeqCompactSpace (OnePoint X) := by
  refine seqCompact_iff.mpr fun K _ hk ↦ isSeqCompact_iff_seqCompactSpace.mpr ?_
  have : PSpace K := PSpace.of_isInducing IsInducing.subtypeVal
  have := isCompact_iff_compactSpace.mp hk
  exact seqCompactSpace_of_countablyCompactSpace_of_pSpace

/-- Countably compact nodec spaces are sequentially compact. -/
theorem seqCompact_nodec (h : NodecSpace X) : SeqCompactSpace (OnePoint X) :=
  seqCompact_iff.mpr fun _ _ hk ↦ h.isSeqCompact hk.isCountablyCompact

end TopologyByExample.OnePointTests
