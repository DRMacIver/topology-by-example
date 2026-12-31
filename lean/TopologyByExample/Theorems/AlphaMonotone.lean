/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionSelection
public import TopologyByExample.Theorems.InducedTightness
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable traces in monotonically normal spaces

For a continuous injection into a monotonically normal space, the image of a
separable subspace is hereditarily Lindelöf. On a countably compact separable
subspace the injection is therefore an embedding with compact first-countable
image. Applying this to the relative closure of a countable set in a countably
compact neighbourhood gives selection results without a strong KC assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.AlphaMonotone

open MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [MonotonicallyNormalSpace X] {e : Y → X}

/-- The image of a separable domain is hereditarily Lindelöf and monotonically normal. -/
theorem range_properties [SeparableSpace Y] (he : Continuous e) :
    MonotonicallyNormalSpace (range e) ∧ HereditarilyLindelofSpace (range e) := by
  have : MonotonicallyNormalSpace (range e) := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  have : SeparableSpace (range e) :=
    rangeFactorization_surjective.denseRange.separableSpace he.rangeFactorization
  exact ⟨‹_›, hereditarilyLindelof countableChainCondition_of_separableSpace⟩

/-- A countably compact separable space admitting a continuous injection into a
monotonically normal space is compact and first countable. -/
theorem compact_first [CountablyCompactSpace Y] [SeparableSpace Y]
    (he : Continuous e) (hi : Injective e) : CompactSpace Y ∧ FirstCountableTopology Y := by
  obtain ⟨hm, hl⟩ := range_properties he
  have := t4 (range e)
  have : StronglyKCSpace (range e) := ⟨fun _ hk ↦ hk.isCompact.isClosed⟩
  have : LocallyCCCSpace Y := LocallyCCCSpace.of_global countableChainCondition_of_separableSpace
  have hi' := rangeFactorization_injective.mpr hi
  have hf := closedEmbedding he.rangeFactorization hi'
  have hc := (CountablyCompactSpace.isCountablyCompact_univ (E := Y)).image he.rangeFactorization
  refine ⟨isCompact_univ_iff.mp ?_, first_of_injection he.rangeFactorization hi'⟩
  simpa only [hi'.preimage_image] using hf.isCompact_preimage hc.isCompact

/-- A countably compact subspace containing a countable dense set has compact
first-countable topology. -/
theorem compact_first_of_dense (he : Continuous e) (hi : Injective e)
    {B C : Set Y} (hb : B.Countable) (hbc : B ⊆ C) (hd : C ⊆ closure B)
    (hc : IsCountablyCompact C) : IsCompact C ∧ FirstCountableTopology C := by
  have := hb.to_subtype
  have : SeparableSpace C := ((denseRange_inclusion_iff hbc).mpr hd).separableSpace'
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  exact (isCompact_iff_compactSpace.and Iff.rfl).mpr
    (compact_first (he.comp continuous_subtypeVal) (hi.comp Subtype.val_injective))

/-- Local countable compactness suffices for a countable base on every countable
trace of the neighbourhood filter. The neighbourhood need not be closed. -/
theorem countable_trace (he : Continuous e) (hi : Injective e) {p : Y} {K : Set Y}
    (hn : K ∈ 𝓝 p) (hk : IsCountablyCompact K) (S : Set Y) (hs : S.Countable) :
    (𝓝[S] p).IsCountablyGenerated := by
  let B := insert p (S ∩ K)
  have hb : B.Countable := (hs.mono inter_subset_left).insert _
  have hsub : B ⊆ K := insert_subset (mem_of_mem_nhds hn) inter_subset_right
  let C := K ∩ closure B
  have hbc : B ⊆ C := subset_inter hsub subset_closure
  have := (compact_first_of_dense he hi hb hbc inter_subset_right
    (compact_inter_closed hk isClosed_closure)).2
  have : (𝓝[C] p).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal (hbc (mem_insert p _))]
    infer_instance
  have hv : C ∈ 𝓝[S] p := mem_of_superset
    (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hn))
    (fun _ h ↦ hbc (mem_insert_of_mem _ h))
  rw [← nhdsWithin_inter_of_mem hv, nhdsWithin_inter']
  infer_instance

/-- With countably compact neighbourhoods the countable traces supply α₁, and
under countable tightness they supply strict Fréchet selection as well. -/
theorem selection (he : Continuous e) (hi : Injective e)
    (hl : ∀ p : Y, ∃ K ∈ 𝓝 p, IsCountablyCompact K) :
    Alpha.Space .one Y ∧ (CountablyTightSpace Y → StrictlyFrechetUrysohn Y) := by
  have ht (p : Y) (S : Set Y) (hs : S.Countable) : (𝓝[S] p).IsCountablyGenerated := by
    obtain ⟨K, hn, hk⟩ := hl p
    exact countable_trace he hi hn hk S hs
  exact ⟨Alpha.of_countably_generated ht, fun _ ↦ strict_of_countable_traces ht⟩

/-- Compact generation and countable tightness imply sequentiality on the domain. -/
theorem sequential_of_injection [CompactlyCoherentSpace Y] [CountablyTightSpace Y]
    (he : Continuous e) (hi : Injective e) : SequentialSpace Y := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    hk.isCountablyCompact
  have h := selection (he.comp (continuous_subtypeVal (p := (· ∈ K))))
    (hi.comp Subtype.val_injective)
    (fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩)
  have := (h.2 (CountablyTightSpace.subtype K)).frechet
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

section CountablyCompact

variable [CountablyCompactSpace X]

/-- The closure of a countable set is compact. -/
theorem omegaBounded (S : Set X) (hs : S.Countable) : IsCompact (closure S) :=
  (compact_first_of_dense continuous_id injective_id hs subset_closure Subset.rfl
    isClosed_closure.isCountablyCompact).1

/-- A sequence has a subsequence converging in its compact first-countable closure. -/
theorem seqCompact : SeqCompactSpace X := by
  constructor
  intro u _
  obtain ⟨hc, hf⟩ := compact_first_of_dense continuous_id injective_id (countable_range u)
    subset_closure Subset.rfl isClosed_closure.isCountablyCompact
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc.isCountablyCompact
  have h : IsSeqCompact (closure (range u)) := isSeqCompact_iff_seqCompactSpace.mpr inferInstance
  obtain ⟨x, _, g, hg, ht⟩ := h (fun n ↦ subset_closure (mem_range_self n))
  exact ⟨x, mem_univ _, g, hg, ht⟩

/-- Countable compactness suffices for α₁ in monotonically normal spaces. -/
theorem alphaOne : Alpha.Space .one X :=
  (selection continuous_id injective_id
    (fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩)).1

/-- With countable tightness, countable compactness gives strict Fréchet selection. -/
theorem strict [CountablyTightSpace X] : StrictlyFrechetUrysohn X :=
  (selection continuous_id injective_id
    (fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩)).2 inferInstance

end CountablyCompact

/-- Compact neighbourhoods suffice for α₁. -/
theorem alphaOne_of_local [WeaklyLocallyCompactSpace X] : Alpha.Space .one X := by
  refine (selection continuous_id injective_id fun x ↦ ?_).1
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨K, hn, hk.isCountablyCompact⟩

/-- Under countable tightness compact neighbourhoods give strict Fréchet selection. -/
theorem strict_of_local [WeaklyLocallyCompactSpace X] [CountablyTightSpace X] :
    StrictlyFrechetUrysohn X := by
  refine (selection continuous_id injective_id fun x ↦ ?_).2 inferInstance
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨K, hn, hk.isCountablyCompact⟩

/-- In a countably tight monotonically normal space, compact generation in the
subspace sense implies sequentiality. -/
theorem sequential [CompactlyCoherentSpace X] [CountablyTightSpace X] : SequentialSpace X :=
  sequential_of_injection continuous_id injective_id

end TopologyByExample.AlphaMonotone
