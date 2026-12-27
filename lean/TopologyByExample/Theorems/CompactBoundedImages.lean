/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.FunctionallyCountableScattered
public import TopologyByExample.Theorems.CountableCompactSubsets
import Mathlib.Tactic.TypeStar

/-!
# Compact sets carrying whole images

Given a continuous map from a compact-bounded space with dense range in a
space of countable π-weight, take a compact set meeting the preimages of
the members of a countable π-base. Its image is dense. In a Hausdorff
target it maps onto the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompactBoundedSpace

/-- For maps with dense range, one compact set suffices to have dense image. -/
theorem exists_compact_dense_image [hp : CountablePiWeight Y] (h : CompactBoundedSpace X)
    {f : X → Y} (hf : Continuous f) (hd : DenseRange f) :
    ∃ K : Set X, IsCompact K ∧ Dense (f '' K) := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  have : Countable B := hc.to_subtype
  rcases isEmpty_or_nonempty B with he | hne
  · refine ⟨∅, isCompact_empty, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
    obtain ⟨V, hv, -⟩ := hr U hu hn
    exact isEmptyElim (⟨V, hv⟩ : B)
  obtain ⟨e, hs⟩ := exists_surjective_nat B
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ f ⁻¹' (e n).val)
    (fun n ↦ (ho _ (e n).property).1.preimage hf)
    (fun n ↦ by
      obtain ⟨_, ht, x, rfl⟩ :=
        hd.inter_open_nonempty _ (ho _ (e n).property).1 (ho _ (e n).property).2
      exact ⟨x, ht⟩)
  refine ⟨K, hk, dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨V, hv, hvu⟩ := hr U hu hn
  obtain ⟨n, he⟩ := hs ⟨V, hv⟩
  obtain ⟨x, hx, hxk⟩ := hm n
  rw [he] at hx
  exact ⟨f x, hvu hx, mem_image_of_mem f hxk⟩

/-- A map into a second-countable Hausdorff space attains its range on a compact set. -/
theorem exists_compact_image [SecondCountableTopology Y] [T2Space Y] (h : CompactBoundedSpace X)
    {f : X → Y} (hf : Continuous f) : ∃ K : Set X, IsCompact K ∧ f '' K = range f := by
  have : CountablePiWeight (range f) := CountablePiWeight.of_second
  obtain ⟨K, hk, hd⟩ := h.exists_compact_dense_image hf.rangeFactorization
    rangeFactorization_surjective.denseRange
  have he := (hk.image hf.rangeFactorization).isClosed.dense_iff.mp hd
  refine ⟨K, hk, Subset.antisymm (image_subset_range _ _) ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, heq⟩ := he.symm.subset (mem_univ (rangeFactorization f x))
  exact ⟨y, hy, congrArg Subtype.val heq⟩

/-- Functional countability can be tested on the compact subspaces here. -/
theorem functionallyCountable (h : CompactBoundedSpace X)
    (hc : ∀ K : Set X, IsCompact K → FunctionallyCountable K) : FunctionallyCountable X := by
  intro f hf
  obtain ⟨K, hk, he⟩ := h.exists_compact_image hf
  simpa only [range_comp, Subtype.range_coe, he] using
    hc K hk (f ∘ Subtype.val) (hf.comp continuous_subtypeVal)

/-- Scattered compact-bounded spaces have countable real images. -/
theorem of_scattered [ScatteredSpace X] (h : CompactBoundedSpace X) :
    FunctionallyCountable X := by
  refine h.functionallyCountable fun K hk ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact FunctionallyCountable.of_sigmaCompact_scattered

/-- Countability of compact sets bounds all continuous real images. -/
theorem of_compactSetsCountable (h : CompactBoundedSpace X) (hc : CompactSetsCountable X) :
    FunctionallyCountable X := by
  intro f hf
  obtain ⟨K, hk, he⟩ := h.exists_compact_image hf
  exact he ▸ (hc K hk).image f

end CompactBoundedSpace

end TopologyByExample
