/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compactness and sequential compactness on all subspaces

Two hereditary covering properties make compactness and sequential compactness
equivalent for every subspace. In the hereditarily paracompact case, pass to the
closure of the sequence within the compact subspace. This gives a compact
hereditarily Lindelöf space, where sequential compactness is already known.

When limits of sequences are unique, the equivalence makes compactness stable
under intersections. In fact saturation of the two compact sets is unnecessary.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactSequenceTests

variable {X : Type*} [TopologicalSpace X]

private theorem hp_subtype [HereditarilyParacompactSpace X] (K : Set X) :
    HereditarilyParacompactSpace K := by
  refine ⟨fun A ↦ ?_⟩
  exact (IsEmbedding.subtypeVal.homeomorphImage A).paracompactSpace_iff.mpr
    (HereditarilyParacompactSpace.out _)

/-- The closure of the range of a sequence is separable, so hereditary
paracompactness makes this closed subspace hereditarily Lindelöf. -/
public theorem seqCompact_of_countablyCompact_hp [CountablyCompactSpace X]
    [HereditarilyParacompactSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  let K := closure (range u)
  have : Countable (range u) := countable_coe_iff.mpr (countable_range u)
  have : SeparableSpace K :=
    SeparableSpace.of_denseRange (inclusion (subset_closure : range u ⊆ K))
      ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have := hp_subtype K
  have := hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact (X := K)
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    isClosed_closure.isCountablyCompact
  have : CompactSpace K := LindelofSpace.compactSpace
  have hs : IsSeqCompact K := isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL
  obtain ⟨x, _, h⟩ := hs (x := u) fun n ↦ subset_closure (mem_range_self n)
  exact ⟨x, mem_univ _, h⟩

private theorem seq_iff_hp [HereditarilyParacompactSpace X] (K : Set X) :
    IsCompact K ↔ IsSeqCompact K := by
  rw [isCompact_iff_compactSpace, isSeqCompact_iff_seqCompactSpace]
  have := hp_subtype K
  have := HereditarilyParacompactSpace.out K
  exact ⟨fun _ ↦ seqCompact_of_countablyCompact_hp,
    fun _ ↦ compactSpace_of_paracompactSpace_of_countablyCompactSpace⟩

private theorem seq_iff_hl [HereditarilyLindelofSpace X] (K : Set X) :
    IsCompact K ↔ IsSeqCompact K := by
  refine ⟨?_, fun h ↦ h.isCountablyCompact.isCompact⟩
  rw [isCompact_iff_compactSpace, isSeqCompact_iff_seqCompactSpace]
  exact fun _ ↦ SequenceLimits.compactHL

/-- Restrict to a subsequence in each factor. The common subsequence has both
limits, which agree by uniqueness. -/
public theorem compact_inter_of_unique [UniqueSequentialLimitsSpace X]
    (h : ∀ K : Set X, IsCompact K ↔ IsSeqCompact K) {A B : Set X}
    (ha : IsCompact A) (hb : IsCompact B) : IsCompact (A ∩ B) := by
  apply (h _).mpr
  intro u hu
  obtain ⟨a, ha', φ, hp, ht⟩ := (h A).mp ha (x := u) fun n ↦ (hu n).1
  obtain ⟨b, hb', ψ, hq, ht'⟩ := (h B).mp hb (x := u ∘ φ) fun n ↦ (hu (φ n)).2
  have e : a = b := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hq.tendsto_atTop) ht'
  subst b
  exact ⟨a, ⟨ha', hb'⟩, φ ∘ ψ, hp.comp hq, ht'⟩

/-- Hereditary paracompactness and uniqueness of sequential limits imply coherence. -/
public theorem coherent_hp [HereditarilyParacompactSpace X] [UniqueSequentialLimitsSpace X] :
    CoherentSpace X :=
  ⟨fun _ _ ha _ hb _ ↦ compact_inter_of_unique seq_iff_hp ha hb⟩

/-- Hereditary Lindelöfness and uniqueness of sequential limits imply coherence. -/
public theorem coherent_hl [HereditarilyLindelofSpace X] [UniqueSequentialLimitsSpace X] :
    CoherentSpace X :=
  ⟨fun _ _ ha _ hb _ ↦ compact_inter_of_unique seq_iff_hl ha hb⟩

/-- An infinite compact set would supply an injective convergent sequence. -/
public theorem anticompact_hp [HereditarilyParacompactSpace X]
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hk ↦ ?_⟩
  by_contra hi
  let e := Set.Infinite.natEmbedding K hi
  obtain ⟨x, _, φ, hp, ht⟩ := (seq_iff_hp K).mp hk
    (x := fun i ↦ (e i : X)) fun i ↦ (e i).property
  exact hn ⟨_, x, (Subtype.val_injective.comp e.injective).comp hp.injective, ht⟩


assert_standard_axioms seqCompact_of_countablyCompact_hp
assert_standard_axioms compact_inter_of_unique
assert_standard_axioms coherent_hp
assert_standard_axioms coherent_hl
assert_standard_axioms anticompact_hp

end TopologyByExample.CompactSequenceTests
