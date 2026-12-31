/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Sequences

/-!
# Compact traces in the one-point Lindelöf extension

Over a metrizable base, removing the added point from any compact subset leaves
an old compact set. A sequence without a convergent subsequence has closed range,
and convergent sequences together with their limits are closed. Both kinds of
sets are still closed in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.LindelofExtension

open Set Filter Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A closed countable set in the old space stays closed. -/
theorem isClosed_image_point {s : Set X} (hs : IsClosed s) (hc : s.Countable) :
    IsClosed (point '' s) := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ by simpa only [compl_compl] using hc.image point⟩
  rw [preimage_compl, point_injective.preimage_image]
  exact hs.isOpen_compl

private theorem compact_inter {K : Set (LindelofExtension X)} (hk : IsCompact K)
    {s : Set X} (hs : IsClosed s) (hc : s.Countable) :
    IsCompact (point ⁻¹' K ∩ s) := by
  rw [isOpenEmbedding_point.isEmbedding.isCompact_iff, image_preimage_inter]
  exact hk.inter_right (isClosed_image_point hs hc)

variable [MetrizableSpace X]

/-- Every compact subset has compact trace on the metrizable open subspace. -/
theorem compact_trace {K : Set (LindelofExtension X)} (hk : IsCompact K) :
    IsCompact (point ⁻¹' K) := by
  apply IsSeqCompact.isCompact
  intro a ha
  by_cases h : ∃ x : X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (a ∘ φ) atTop (𝓝 x)
  · obtain ⟨x, φ, hφ, hlim⟩ := h
    have ht := compact_inter hk hlim.isCompact_insert_range.isClosed
      ((countable_range _).insert x)
    have hx := ht.isClosed.mem_of_tendsto hlim
      (.of_forall fun n ↦ ⟨ha (φ n), mem_insert_of_mem _ (mem_range_self n)⟩)
    exact ⟨x, hx.1, φ, hφ, hlim⟩
  push Not at h
  have ht := compact_inter hk (isClosed_range_of_not_tendsto h) (countable_range a)
  obtain ⟨x, hx, φ, hφ, hlim⟩ := ht.isSeqCompact (fun n ↦ ⟨ha n, mem_range_self n⟩)
  exact ⟨x, hx.1, φ, hφ, hlim⟩

/-- Over a metrizable space the extension is KC precisely when each old compactum is
countable. -/
theorem kc_iff : KCSpace (LindelofExtension X) ↔ CompactSetsCountable X := by
  constructor
  · intro h K hk
    have ho := (h.isClosed_of_isCompact _ (hk.image isOpenEmbedding_point.continuous)).isOpen_compl
    have hc := (isOpen_iff.mp ho).2 (by simp)
    rw [compl_compl] at hc
    simpa only [point_injective.preimage_image] using hc.preimage point_injective
  intro h
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp ⟨(compact_trace hk).isClosed.isOpen_compl, ?_⟩⟩
  intro ht
  rw [compl_compl]
  apply ((h _ (compact_trace hk)).image point).mono
  rintro (x | _) hx
  · exact mem_image_of_mem point hx
  · exact (ht hx).elim

/-- Countability of compacta survives adjoining the point to a metrizable space. -/
theorem compact_countable (h : CompactSetsCountable X) :
    CompactSetsCountable (LindelofExtension X) := by
  intro K hk
  apply (((h _ (compact_trace hk)).image point).insert top).mono
  rintro (_ | x) hx
  · exact mem_insert_of_mem _ (mem_image_of_mem point hx)
  · exact mem_insert _ _

/-- If the old space is uncountable but has only countable compacta, it is a nonclosed
subset of the extension whose trace on every compactum is closed. -/
theorem not_coherent (hu : ¬ Countable X) (hc : CompactSetsCountable X) :
    ¬ CompactlyCoherentSpace (LindelofExtension X) := by
  intro h
  apply hu
  apply open_top_iff.mp
  rw [← isClosed_compl_iff, ← range_point]
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have ht := compact_trace hk
  have hf := (isClosed_image_point ht.isClosed (hc _ ht)).preimage
    (continuous_subtypeVal (p := (· ∈ K)))
  rw [image_preimage_eq_inter_range, preimage_inter,
    inter_eq_right.mpr (fun x _ ↦ x.property)] at hf
  exact hf

/-- Add the singleton of the new point to a countable k-network. -/
theorem kNetwork [CountableKNetwork X] : CountableKNetwork (LindelofExtension X) := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  refine ⟨insert {top} (image point '' N), (hc.image _).insert _, ?_⟩
  intro K hk U ho hu
  obtain ⟨F, hf, hfin, hK, hU⟩ := hn _ (compact_trace hk) _
    (isOpen_iff.mp ho).1 (preimage_mono hu)
  let G := image point '' F
  have hs : ⋃₀ G ⊆ U := by
    rintro _ ⟨_, ⟨V, hv, rfl⟩, y, hy, rfl⟩
    exact hU (mem_sUnion_of_mem hy hv)
  have ht : ∀ x : X, point x ∈ K → point x ∈ ⋃₀ G := by
    intro x hx
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (hK hx)
    exact mem_sUnion_of_mem (mem_image_of_mem point hy) (mem_image_of_mem (image point) hv)
  by_cases h : top ∈ K
  · refine ⟨insert {top} G, insert_subset_insert (image_mono hf), (hfin.image _).insert _, ?_, ?_⟩
    · rw [sUnion_insert]
      rintro (x | _) hx
      · exact Or.inr (ht x hx)
      · exact Or.inl rfl
    · rw [sUnion_insert]
      exact union_subset (singleton_subset_iff.mpr (hu h)) hs
  refine ⟨G, (image_mono hf).trans (subset_insert _ _), hfin.image _, ?_, hs⟩
  rintro (x | _) hx
  · exact ht x hx
  · exact (h hx).elim

end TopologyByExample.LindelofExtension
