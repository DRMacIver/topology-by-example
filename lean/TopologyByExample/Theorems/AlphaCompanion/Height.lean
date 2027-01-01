/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CompactHausdorffCore
public import Mathlib.Topology.Compactness.CountablyCompact
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Compactness and sequentiality at finite height

Induct on the height of a countably compact set. A finite subcover
of its derivative can miss only finitely many points. Thus every
countably compact subset of a space of finite height is compact,
without a separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S : Set X}

/-- The relative derivative of a countably compact set is countably compact. -/
theorem countablyCompact_cbDerivedSet (h : IsCountablyCompact S) :
    IsCountablyCompact (cbDerivedSet S) := by
  refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
  obtain ⟨x, hx, he⟩ := h.seq_clusterPt u (hu.mono fun _ hh ↦ hh.1)
  refine ⟨x, ?_, he⟩
  by_contra hn
  have hs : cbDerivedSet S ⊆ S \ {x} := fun z hz ↦
    ⟨hz.1, fun h ↦ hn ((show z = x from h) ▸ hz)⟩
  exact hn ⟨hx, mem_closure_iff_clusterPt.mpr
    (he.clusterPt.mono (tendsto_principal.mpr (hu.mono fun _ hh ↦ hs hh)))⟩

/-- A countably compact subset of finite height is compact. -/
theorem compact_of_countablyCompact_of_height (h : IsCountablyCompact S) {n : ℕ}
    (hn : cbDerivedSetIter n S = ∅) : IsCompact S := by
  induction n generalizing S with
  | zero =>
    change S = ∅ at hn
    exact hn.symm ▸ isCompact_empty
  | succ n ih =>
    rw [cbDerivedSetIter_succ_eq] at hn
    have hc := ih (countablyCompact_cbDerivedSet h) hn
    refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hu ↦ ?_
    obtain ⟨F, hf⟩ := hc.elim_finite_subcover U ho fun _ hh ↦ hu hh.1
    let V := ⋃ i ∈ F, U i
    have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
    have he : (S \ V).Finite := by
      by_contra hi
      obtain ⟨x, hx, ha⟩ := h.exists_accPt_of_infinite sdiff_subset hi
      have hm := mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp ha)
      have hd : x ∈ cbDerivedSet S := ⟨hx, closure_mono
        (sdiff_subset_sdiff (show S \ V ⊆ S from sdiff_subset) Subset.rfl) hm⟩
      have he : (S \ V) \ {x} ⊆ Vᶜ := fun _ hh ↦ hh.1.2
      exact (hv.isClosed_compl.closure_subset (closure_mono he hm)) (hf hd)
    obtain ⟨G, hg⟩ := he.isCompact.elim_finite_subcover U ho fun _ hh ↦ hu hh.1
    classical
    refine ⟨F ∪ G, fun x hx ↦ ?_⟩
    by_cases h : x ∈ V
    · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hm⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hg ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hm⟩

/-- The same height bound works on all subsets. -/
theorem compact_of_countablyCompact_of_finiteRank [FiniteCantorBendixsonRankSpace X]
    (h : IsCountablyCompact S) : IsCompact S := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  have hs (i) : cbDerivedSetIter i S ⊆ cbDerivedSetIter i univ := by
    induction i with
    | zero => exact subset_univ _
    | succ i ih =>
      exact fun _ hh ↦ ⟨ih hh.1, closure_mono (sdiff_subset_sdiff ih Subset.rfl) hh.2⟩
  exact compact_of_countablyCompact_of_height h (eq_empty_of_subset_empty (hn ▸ hs n))

/-- In the Hausdorff case countable compactness and finite height
give both compactness and sequentiality. -/
theorem compact_sequential_of_finiteRank [CountablyCompactSpace X] [T2Space X]
    [FiniteCantorBendixsonRankSpace X] : CompactSpace X ∧ SequentialSpace X := by
  have : CompactSpace X := isCompact_univ_iff.mp
    (compact_of_countablyCompact_of_finiteRank CountablyCompactSpace.isCountablyCompact_univ)
  have : ScatteredSpace X := scatteredSpace_of_finiteCantorBendixsonRankSpace
  have : SeqCompactSpace X := CompactHausdorff.compact_t2_scattered_seqCompact
  refine ⟨inferInstance, ⟨fun S hs ↦ ?_⟩⟩
  have hc : IsSeqCompact S := by
    intro u hu
    obtain ⟨x, r, hr, ht⟩ := SeqCompactSpace.tendsto_subseq u
    exact ⟨x, hs (fun _ ↦ hu _) ht, r, hr, ht⟩
  exact (compact_of_countablyCompact_of_finiteRank hc.isCountablyCompact).isClosed

end TopologyByExample
