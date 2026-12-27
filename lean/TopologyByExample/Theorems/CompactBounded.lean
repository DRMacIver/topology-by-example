/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.TotallyCountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Compact sets meeting sequences of open sets

One compact set can be required to meet every member of a sequence
of nonempty open sets, or just infinitely many of them. Both forms
give useful criteria for preserving compactness properties in products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For each sequence of nonempty opens, one compact set meets them all. -/
def CompactBoundedSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ K : Set X, IsCompact K ∧ ∀ n, (U n ∩ K).Nonempty

/-- For each sequence of nonempty opens, one compact set meets infinitely many. -/
def WeaklyCompactBoundedSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ K : Set X, IsCompact K ∧ ∃ᶠ n in atTop, (U n ∩ K).Nonempty

namespace CompactBoundedSpace

/-- Countable subsets with compact closure supply compact witnesses. -/
theorem of_omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactBoundedSpace X := by
  intro U _ hn
  choose u hu using hn
  exact ⟨_, h _ (countable_range u), fun n ↦ ⟨_, hu n, subset_closure (mem_range_self n)⟩⟩

/-- Compact-boundedness entails its weak form. -/
theorem weakly (h : CompactBoundedSpace X) : WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h U ho hn
  exact ⟨K, hk, (Eventually.of_forall hm).frequently⟩

/-- A dense compact subspace suffices. -/
theorem of_compact_dense {K : Set X} (hk : IsCompact K) (hd : Dense K) :
    CompactBoundedSpace X :=
  fun _ ho hn ↦ ⟨K, hk, fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)⟩

/-- Dense continuous images preserve compact-boundedness. -/
theorem dense_image (h : CompactBoundedSpace X) {f : X → Y} (hf : Continuous f)
    (hd : DenseRange f) : CompactBoundedSpace Y := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ f ⁻¹' U n) (fun n ↦ (ho n).preimage hf)
    (fun n ↦ hd.exists_mem_open (ho n) (hn n))
  refine ⟨_, hk.image hf, fun n ↦ ?_⟩
  obtain ⟨x, hx, hxk⟩ := hm n
  exact ⟨f x, hx, mem_image_of_mem _ hxk⟩

/-- Homeomorphism invariance of compact-boundedness. -/
theorem invariant (e : X ≃ₜ Y) : CompactBoundedSpace X ↔ CompactBoundedSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end CompactBoundedSpace

namespace WeaklyCompactBoundedSpace

/-- Compact containment of point subsequences suffices. -/
theorem of_totallyCountablyCompact (h : TotallyCountablyCompactSpace X) :
    WeaklyCompactBoundedSpace X := by
  intro U _ hn
  choose u hu using hn
  obtain ⟨K, hk, hm⟩ := h u
  exact ⟨K, hk, hm.mono fun n hx ↦ ⟨_, hu n, hx⟩⟩

/-- A converging choice supplies a compact set by adjoining the limit. -/
theorem of_selectivelySequentiallyPseudocompact
    (h : SelectivelySequentiallyPseudocompactSpace X) : WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, φ, hφ, ht⟩ := h U ho hn
  refine ⟨_, ht.isCompact_insert_range, hφ.tendsto_atTop.frequently ?_⟩
  exact (Eventually.of_forall fun n ↦ ⟨_, hu (φ n), .inr (mem_range_self n)⟩).frequently

/-- For compactly coherent spaces a clustering selection suffices. -/
theorem of_selectivelyPseudocompact [CompactlyCoherentSpace X]
    (h : SelectivelyPseudocompactSpace X) : WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := h U ho hn
  obtain ⟨K, hk, hm⟩ := TotallyCountablyCompactSpace.frequently_compact hx
  exact ⟨K, hk, hm.mono fun n hx ↦ ⟨_, hu n, hx⟩⟩

/-- Choose points in the compact set whenever possible, then take a cluster point there. -/
theorem selectivelyPseudocompact (h : WeaklyCompactBoundedSpace X) :
    SelectivelyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h U ho hn
  obtain ⟨φ, hφ, hi⟩ := extraction_of_frequently_atTop hm
  choose v hv hv' using hi
  obtain ⟨u, hu, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice hn hφ hv
  obtain ⟨x, -, hx⟩ := hk.exists_mapClusterPt_of_frequently (l := atTop)
    (f := v) (Eventually.of_forall hv').frequently
  refine ⟨u, hu, x, .of_comp hφ.tendsto_atTop ?_⟩
  rwa [he]

/-- Dense continuous images preserve weak compact-boundedness. -/
theorem dense_image (h : WeaklyCompactBoundedSpace X) {f : X → Y} (hf : Continuous f)
    (hd : DenseRange f) : WeaklyCompactBoundedSpace Y := by
  intro U ho hn
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ f ⁻¹' U n) (fun n ↦ (ho n).preimage hf)
    (fun n ↦ hd.exists_mem_open (ho n) (hn n))
  exact ⟨_, hk.image hf, hm.mono fun _ ⟨x, hx, hxk⟩ ↦ ⟨f x, hx, mem_image_of_mem _ hxk⟩⟩

/-- Homeomorphism invariance of weak compact-boundedness. -/
theorem invariant (e : X ≃ₜ Y) : WeaklyCompactBoundedSpace X ↔ WeaklyCompactBoundedSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

end WeaklyCompactBoundedSpace

end TopologyByExample
