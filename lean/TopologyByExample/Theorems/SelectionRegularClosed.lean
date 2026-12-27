/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Tactic.TypeStar

/-!
# Passing to regular closed subspaces

A nonempty open set in the closure of an open set contains a nonempty
ambient open set. This supplies tests for all seven open selection
properties, and closedness retains the cluster points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

variable {G : Set X}

private theorem open_trace (hg : IsOpen G) {W : Set (closure G)} (ho : IsOpen W)
    (hn : W.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ Subtype.val '' W := by
  obtain ⟨O, hO, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  refine ⟨O ∩ G, hO.inter hg, mem_closure_iff.mp x.property O hO hx, ?_⟩
  exact fun y hy ↦ ⟨⟨y, subset_closure hy.2⟩, hy.1, rfl⟩

private theorem cluster_in_subspace {F : Set X} (hf : IsClosed F) {u : ℕ → F}
    {x : X} (hx : MapClusterPt x atTop (Subtype.val ∘ u)) :
    ∃ z, MapClusterPt z atTop u := by
  have hm : x ∈ F := hf.mem_of_mapClusterPt hx (Eventually.of_forall fun n ↦ (u n).property)
  refine ⟨⟨x, hm⟩, ?_⟩
  apply (IsInducing.subtypeVal.mapClusterPt_iff).mp
  rwa [MapClusterPt, map_map]

/-- Countable pracompactness passes to the closure of each open set. -/
theorem CountablyPracompactSpace.closure_open (h : CountablyPracompactSpace X)
    (hg : IsOpen G) : CountablyPracompactSpace (closure G) := by
  obtain ⟨D, hd, hc⟩ := h
  refine ⟨Subtype.val ⁻¹' D, dense_iff_inter_open.mpr ?_, fun u hu ↦ ?_⟩
  · intro W ho hn
    obtain ⟨V, hv, hm, hs⟩ := open_trace hg ho hn
    obtain ⟨y, hy, hm⟩ := hd.inter_open_nonempty V hv hm
    obtain ⟨z, hz, rfl⟩ := hs hy
    exact ⟨z, hz, hm⟩
  obtain ⟨x, hx⟩ := hc (Subtype.val ∘ u) hu
  exact cluster_in_subspace isClosed_closure hx

/-- Selective pseudocompactness passes to regular closed subspaces. -/
theorem SelectivelyPseudocompactSpace.closure_open (h : SelectivelyPseudocompactSpace X)
    (hg : IsOpen G) : SelectivelyPseudocompactSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨u, hu, x, hx⟩ := h V hv hm
  choose v hmem he using fun n ↦ hs n (hu n)
  rw [show u = Subtype.val ∘ v from (funext he).symm] at hx
  exact ⟨v, hmem, cluster_in_subspace isClosed_closure hx⟩

/-- Converging selected subsequences remain in the regular closed subspace. -/
theorem SelectivelySequentiallyPseudocompactSpace.closure_open
    (h : SelectivelySequentiallyPseudocompactSpace X)
    (hg : IsOpen G) : SelectivelySequentiallyPseudocompactSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨u, hu, x, φ, hφ, ht⟩ := h V hv hm
  choose v hmem he using fun n ↦ hs n (hu n)
  rw [show u = Subtype.val ∘ v from (funext he).symm] at ht
  have hx : x ∈ closure G := isClosed_closure.mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ (v (φ n)).property)
  exact ⟨v, hmem, ⟨x, hx⟩, φ, hφ, IsInducing.subtypeVal.tendsto_nhds_iff.mpr ht⟩

omit [TopologicalSpace X] in
private theorem hits_trace {F V : Set X} {W S : Set F} {O : Set X}
    (hs : V ⊆ Subtype.val '' W) (ho : Subtype.val ⁻¹' O ⊆ S)
    (hh : (O ∩ V).Nonempty) : (S ∩ W).Nonempty := by
  obtain ⟨x, hx, h⟩ := hh
  obtain ⟨z, hz, rfl⟩ := hs h
  exact ⟨z, ho hx, hz⟩

private theorem mem_of_hits {F : Set X} (hf : IsClosed F)
    {V : ℕ → Set X} (hs : ∀ n, V n ⊆ F) {x : X}
    (hx : ∀ O ∈ 𝓝 x, ∃ n, (O ∩ V n).Nonempty) : x ∈ F := by
  by_contra he
  obtain ⟨n, y, hy, hm⟩ := hx _ (hf.isOpen_compl.mem_nhds he)
  exact hy (hs n hm)

/-- Sequential pseudocompactness passes to regular closed subspaces. -/
theorem SequentiallyPseudocompactSpace.closure_open (h : SequentiallyPseudocompactSpace X)
    (hg : IsOpen G) : SequentiallyPseudocompactSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨x, φ, hφ, hx⟩ := h V hv hm
  have ht (n) : V n ⊆ closure G := (hs n).trans (image_subset_iff.mpr fun z _ ↦ z.property)
  have hc := mem_of_hits isClosed_closure (fun n ↦ ht (φ n)) (x := x)
    (fun O hu ↦ (hx O hu).exists)
  refine ⟨⟨x, hc⟩, φ, hφ, fun S hS ↦ ?_⟩
  rw [IsInducing.subtypeVal.nhds_eq_comap] at hS
  obtain ⟨O, ho, hsub⟩ := hS
  exact (hx O ho).mono fun n ↦ hits_trace (hs (φ n)) hsub

/-- Feeble compactness passes to regular closed subspaces. -/
theorem FeeblyCompactSpace.closure_open (h : FeeblyCompactSpace X)
    (hg : IsOpen G) : FeeblyCompactSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨x, hx⟩ := h V hv hm
  have ht (n) : V n ⊆ closure G := (hs n).trans (image_subset_iff.mpr fun z _ ↦ z.property)
  have hc := mem_of_hits isClosed_closure ht (x := x) (fun O hu ↦ (hx O hu).exists)
  refine ⟨⟨x, hc⟩, fun S hS ↦ ?_⟩
  rw [IsInducing.subtypeVal.nhds_eq_comap] at hS
  obtain ⟨O, ho, hsub⟩ := hS
  exact (hx O ho).mono fun n ↦ hits_trace (hs n) hsub

omit [TopologicalSpace X] in
private theorem hits_compact {F V K : Set X} {W : Set F}
    (hs : V ⊆ Subtype.val '' W) (hh : (V ∩ K).Nonempty) :
    (W ∩ (Subtype.val ⁻¹' K)).Nonempty := by
  obtain ⟨x, hx, h⟩ := hh
  obtain ⟨z, hz, rfl⟩ := hs hx
  exact ⟨z, hz, h⟩

/-- Compact-boundedness passes to regular closed subspaces. -/
theorem CompactBoundedSpace.closure_open (h : CompactBoundedSpace X)
    (hg : IsOpen G) : CompactBoundedSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨K, hk, hh⟩ := h V hv hm
  exact ⟨_, isClosed_closure.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage hk,
    fun n ↦ hits_compact (hs n) (hh n)⟩

/-- Weak compact-boundedness passes to regular closed subspaces. -/
theorem WeaklyCompactBoundedSpace.closure_open (h : WeaklyCompactBoundedSpace X)
    (hg : IsOpen G) : WeaklyCompactBoundedSpace (closure G) := by
  intro W ho hn
  choose V hv hm hs using fun n ↦ open_trace hg (ho n) (hn n)
  obtain ⟨K, hk, hh⟩ := h V hv hm
  exact ⟨_, isClosed_closure.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage hk,
    hh.mono fun n ↦ hits_compact (hs n)⟩

end TopologyByExample
