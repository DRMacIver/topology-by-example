/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.PseudocompactSelectionsProducts
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.TypeStar

/-!
# Criteria involving a countable π-base, isolated points and Cantor cubes

Compact-boundedness reduces to one dense compact set in spaces
of countable π-weight. Dense isolated points instead force restrictions
on the behaviour of sequences in the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompactBoundedSpace

/-- Compact-boundedness and countable π-weight give a dense compact set. -/
theorem compact_dense [hp : CountablePiWeight X] (h : CompactBoundedSpace X) :
    ∃ K : Set X, IsCompact K ∧ Dense K := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  have : Countable B := hc.to_subtype
  rcases isEmpty_or_nonempty B with he | hne
  · refine ⟨∅, isCompact_empty, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
    obtain ⟨V, hv, -⟩ := hr U hu hn
    exact isEmptyElim (⟨V, hv⟩ : B)
  obtain ⟨e, hs⟩ := exists_surjective_nat B
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ (e n).val) (fun n ↦ (ho _ (e n).property).1)
    (fun n ↦ (ho _ (e n).property).2)
  refine ⟨K, hk, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨V, hv, hvu⟩ := hr U hu hn
  obtain ⟨n, he⟩ := hs ⟨V, hv⟩
  have ht := hm n
  rw [he] at ht
  exact ht.mono (inter_subset_inter hvu Subset.rfl)

/-- In KC spaces of countable π-weight compact-boundedness forces compactness. -/
theorem compact [CountablePiWeight X] [KCSpace X] (h : CompactBoundedSpace X) :
    CompactSpace X := by
  obtain ⟨K, hk, hd⟩ := h.compact_dense
  rw [(KCSpace.isClosed_of_isCompact _ hk).dense_iff.mp hd] at hk
  exact isCompact_univ_iff.mp hk

/-- Without a separation hypothesis we still get quasi-H-closedness. -/
theorem quasiHClosed [CountablePiWeight X] (h : CompactBoundedSpace X) :
    QuasiHClosedSpace X := by
  obtain ⟨K, hk, hd⟩ := h.compact_dense
  refine QuasiHClosedSpace.iff_dense.mpr fun 𝒰 ho hc ↦ ?_
  obtain ⟨s, hs, hf, hcov⟩ := hk.elim_finite_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  refine ⟨hf.toFinset, fun U hU ↦ hs (hf.mem_toFinset.mp hU), hd.mono ?_⟩
  intro x hx
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_iUnion₂.mpr ⟨U, hf.mem_toFinset.mpr hU, hxU⟩

end CompactBoundedSpace

/-- A sequence of distinct isolated points forces an injective converging subsequence. -/
theorem SequentiallyPseudocompactSpace.has_nontrivial_sequence
    (h : SequentiallyPseudocompactSpace X) (hi : {x : X | IsOpen ({x} : Set X)}.Infinite) :
    HasNontrivialConvergentSequence X := by
  let e := hi.natEmbedding _
  obtain ⟨x, φ, hφ, hx⟩ := h (fun n ↦ {(e n).val}) (fun n ↦ (e n).property)
    (fun _ ↦ singleton_nonempty _)
  refine ⟨fun n ↦ (e (φ n)).val, x, Subtype.val_injective.comp
    (e.injective.comp hφ.injective), tendsto_def.mpr fun V hv ↦ ?_⟩
  refine (hx V hv).mono fun n ⟨y, hy, he⟩ ↦ ?_
  rw [mem_singleton_iff.mp he] at hy
  exact hy

/-- An infinite T₁ space with dense isolated points and sequential pseudocompactness
contains a nontrivial convergent sequence. -/
theorem SequentiallyPseudocompactSpace.of_denseIsolatedPoints [T1Space X] [Infinite X]
    (h : SequentiallyPseudocompactSpace X) (hd : DenseIsolatedPoints X) :
    HasNontrivialConvergentSequence X := by
  refine h.has_nontrivial_sequence fun hf ↦ ?_
  have ht : Dense {x : X | IsOpen ({x} : Set X)} := hd
  rw [hf.isClosed.dense_iff.mp ht] at hf
  exact infinite_univ hf

/-- Convergent selections in dyadic spaces, including the empty space. -/
theorem SelectivelySequentiallyPseudocompactSpace.of_dyadic [h : DyadicSpace X] :
    SelectivelySequentiallyPseudocompactSpace X := by
  rcases h.out.2.2 with he | ⟨ι, f, hf, hs⟩
  · exact fun _ _ hn ↦ isEmptyElim (hn 0).choose
  have hc : SelectivelySequentiallyPseudocompactSpace (ι → Bool) :=
    pi fun _ ↦ of_seqCompact
  exact hc.dense_image hf hs.denseRange

end TopologyByExample
