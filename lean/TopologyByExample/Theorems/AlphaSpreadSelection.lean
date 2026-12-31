/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadCompact
public import TopologyByExample.Theorems.AlphaCountableTraces
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CpDevelopable
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.InducedTightness
import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# Selection on hereditarily collectionwise normal spaces under Martin's axiom

Separable subspaces have countable spread. For compact neighbourhoods
or compact closures of countable sets this makes every closed separable
test space first countable. Countable tightness allows strict selection
on these test spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

variable {X : Type*} [TopologicalSpace X]

variable [R1Space X] [HereditarilyCollectionwiseNormalSpace X]

omit [R1Space X] in
/-- The countable chain condition bounds the spread in a hereditarily
collectionwise normal space. -/
theorem spread_of_separable [SeparableSpace X] : CountableSpread X :=
  SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal
    countableChainCondition_of_separableSpace

/-- Closed separable subspaces inherit compact neighbourhoods. -/
theorem local_selection [WeaklyLocallyCompactSpace X] (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    Alpha.Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) := by
  apply Alpha.selection_of_separable
  intro C hc _
  have : HereditarilyCollectionwiseNormalSpace C :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : CountableSpread C := spread_of_separable
  have := hc.weaklyLocallyCompactSpace
  exact (local_spread h).2.2

/-- Compact closures of countable sets make every closed separable test
space compact. -/
theorem bounded_selection (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    Alpha.Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) := by
  apply Alpha.selection_of_separable
  intro C hc _
  have : HereditarilyCollectionwiseNormalSpace C :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : CountableSpread C := spread_of_separable
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense C
  have hk : IsCompact C := by
    refine (hb _ (hd.image Subtype.val)).of_isClosed_subset hc fun x hx ↦ ?_
    exact closure_subtype.mp (hdense ⟨x, hx⟩)
  have : CompactSpace C := isCompact_iff_compactSpace.mp hk
  exact (local_spread h).2.2

/-- A sequence has a compact separable range closure with a countable
base at every point, so it has a convergent subsequence. -/
theorem bounded_seqCompact (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) : SeqCompactSpace X := by
  constructor
  intro u _
  let C := closure (range u)
  have : CompactSpace C := isCompact_iff_compactSpace.mp (hb _ (countable_range u))
  have : HereditarilyCollectionwiseNormalSpace C :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have := (countable_range u).to_subtype
  have : SeparableSpace C :=
    ((denseRange_inclusion_iff (subset_closure (s := range u))).mpr Subset.rfl).separableSpace'
  have : CountableSpread C := spread_of_separable
  have : FirstCountableTopology C := (local_spread h).2.2
  have hs : IsSeqCompact C := isSeqCompact_iff_seqCompactSpace.mpr inferInstance
  obtain ⟨x, -, g, hg, ht⟩ := hs (fun n ↦ subset_closure (mem_range_self n))
  exact ⟨x, mem_univ _, g, hg, ht⟩

/-- Compact tests admit strict Fréchet selection under countable tightness. -/
theorem sequential_of_collectionwise [CompactlyCoherentSpace X] [CountablyTightSpace X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) : SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have : HereditarilyCollectionwiseNormalSpace K :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have := ((local_selection h).2 (CountablyTightSpace.subtype K)).frechet
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.AlphaSpread
