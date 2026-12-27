/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.UrysohnsLemma

/-!
# Spaces with only countable compact subsets

Countability of compacta pulls back along continuous maps
with countable fibres. A Hausdorff space with only countable
compact subsets is punctiform.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- Every compact subset of the space is countable. -/
abbrev CompactSetsCountable (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ K : Set X, IsCompact K → K.Countable

namespace CompactSetsCountable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous countable-to-one map pulls the property back. -/
theorem of_countable_fibres (h : CompactSetsCountable Y) {f : X → Y}
    (hf : Continuous f) (hc : ∀ y, (f ⁻¹' {y}).Countable) : CompactSetsCountable X := by
  intro K hk
  have he : (⋃ y ∈ f '' K, f ⁻¹' {y}).Countable :=
    (h _ (hk.image hf)).biUnion fun y _ ↦ hc y
  exact he.mono fun x hx ↦ mem_iUnion₂.mpr ⟨f x, mem_image_of_mem _ hx, rfl⟩

/-- In particular it pulls back along continuous injections. -/
theorem of_injective (h : CompactSetsCountable Y) {f : X → Y}
    (hf : Continuous f) (hi : Injective f) : CompactSetsCountable X :=
  fun _ hk ↦ countable_of_injective_of_countable_image hi.injOn (h _ (hk.image hf))

/-- Invariance under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : CompactSetsCountable X ↔ CompactSetsCountable Y :=
  ⟨fun h ↦ of_injective h e.symm.continuous e.symm.injective,
    fun h ↦ of_injective h e.continuous e.injective⟩

/-- Countability suffices. -/
theorem of_countable [Countable X] : CompactSetsCountable X :=
  fun K _ ↦ to_countable K

/-- An anticompact space has only countable compact subsets. -/
theorem of_anticompact [AnticompactSpace X] : CompactSetsCountable X :=
  fun _ hk ↦ (AnticompactSpace.finite_of_isCompact _ hk).countable

/-- A countable union of countable compact subsets is countable. -/
theorem countable_of_sigmaCompact [SigmaCompactSpace X] (h : CompactSetsCountable X) :
    Countable X := by
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  rw [← countable_univ_iff, ← he]
  exact countable_iUnion fun n ↦ h _ (hk n)

/-- In a Hausdorff space, each compact subset is totally disconnected. -/
theorem punctiform [T2Space X] (h : CompactSetsCountable X) : PunctiformSpace X where
  out K hk hp := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hp
    have : Countable K := (h _ hk).to_subtype
    have hn : (univ : Set K).Subsingleton :=
      (to_countable (univ : Set K)).isTotallyDisconnected _ Subset.rfl isPreconnected_univ
    exact fun x hx y hy ↦ congrArg Subtype.val
      (hn (mem_univ (⟨x, hx⟩ : K)) (mem_univ (⟨y, hy⟩ : K)))

/-- Compact subsets of a product are controlled by their two projections. -/
theorem prod (h : CompactSetsCountable X) (k : CompactSetsCountable Y) :
    CompactSetsCountable (X × Y) := by
  intro K hk
  refine ((h _ (hk.image continuous_fst)).prod (k _ (hk.image continuous_snd))).mono ?_
  exact fun _ hp ↦ ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩

/-- Reflection to each factor with nonempty partner. -/
theorem of_prod [Nonempty Y] (h : CompactSetsCountable (X × Y)) :
    CompactSetsCountable X :=
  of_injective h (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
    (fun _ _ he ↦ congrArg Prod.fst he)

/-- A sum has only countable compact subsets precisely when both summands do. -/
theorem sum_iff : CompactSetsCountable (X ⊕ Y) ↔
    CompactSetsCountable X ∧ CompactSetsCountable Y := by
  refine ⟨fun h ↦ ⟨of_injective h continuous_inl Sum.inl_injective,
    of_injective h continuous_inr Sum.inr_injective⟩, ?_⟩
  rintro ⟨h, k⟩ K hk
  have hl := h _ (IsClosedEmbedding.inl.isCompact_preimage hk)
  have hr := k _ (IsClosedEmbedding.inr.isCompact_preimage hk)
  refine ((hl.image Sum.inl).union (hr.image Sum.inr)).mono ?_
  rintro (x | y) hp
  · exact .inl ⟨x, hp, rfl⟩
  exact .inr ⟨y, hp, rfl⟩

end CompactSetsCountable

end TopologyByExample
