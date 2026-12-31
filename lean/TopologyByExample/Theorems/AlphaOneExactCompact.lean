/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Operators.CoreOnePointTransfers
import TopologyByExample.Theorems.SparseTwin006

/-!
# Exact compactness tests in one-point compactifications

A set containing infinity is compact precisely when its trace on each
closed compact set of the original space is compact. This characterises
the KC property of the compactification in terms of compact coherence.
Countably compact sets give a further exact criterion for strong KC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

variable {X : Type*} [TopologicalSpace X]

/-- The compactness of a set containing infinity can be tested on closed
compact subsets of the original space. -/
theorem compact_iff {A : Set (OnePoint X)} (ha : ∞ ∈ A) :
    IsCompact A ↔ ∀ K : Set X, IsClosed K → IsCompact K →
      IsCompact (((↑) : X → OnePoint X) ⁻¹' A ∩ K) := by
  let j : X → OnePoint X := (↑)
  constructor
  · intro h K hc hk
    rw [isOpenEmbedding_coe.isEmbedding.isCompact_iff, image_preimage_inter]
    exact h.inter_right (isClosed_image_coe.mpr ⟨hc, hk⟩)
  intro h
  classical
  refine isCompact_of_finite_subcover fun U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha)
  obtain ⟨hc, hk⟩ := (isOpen_iff_of_mem hi).mp (ho i)
  have hh := (h _ hc hk).image OnePoint.continuous_coe
  rw [image_preimage_inter] at hh
  obtain ⟨F, hF⟩ := hh.elim_finite_subcover U ho (inter_subset_left.trans hcov)
  refine ⟨insert i F, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm⟩
  have he : y ∈ j '' (j ⁻¹' U i)ᶜ := by
    cases y with
    | infty => exact (hm hi).elim
    | coe x => exact ⟨x, hm, rfl⟩
  obtain ⟨k, hk, hky⟩ := mem_iUnion₂.mp (hF ⟨hy, he⟩)
  exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hky⟩

/-- A KC compactification forces compact coherence of its open subspace. -/
theorem coherent_of_kc [KCSpace (OnePoint X)] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hf ↦ ?_
  let j : X → OnePoint X := (↑)
  let B := insert ∞ (j '' A)
  have he : j ⁻¹' B = A := by
    ext x
    exact ⟨fun hx ↦ (coe_injective.mem_set_image).mp
      (hx.resolve_left (coe_ne_infty x)), fun hx ↦ .inr (mem_image_of_mem j hx)⟩
  have hb : IsCompact B := by
    refine (compact_iff (mem_insert _ _)).mpr fun K _ hk ↦ ?_
    change IsCompact (j ⁻¹' B ∩ K)
    rw [he]
    have := isCompact_iff_compactSpace.mp hk
    have ht := ((hf K hk).isCompact).image continuous_subtypeVal
    rwa [Subtype.image_preimage_val, inter_comm] at ht
  have hc := (isClosed_iff_of_mem (show ∞ ∈ B from mem_insert _ _)).mp
    (KCSpace.isClosed_of_isCompact _ hb)
  exact he ▸ hc

/-- If compact sets are closed, compact coherence suffices to lift KC. -/
theorem kc_of_coherent [KCSpace X] [CompactlyCoherentSpace X] : KCSpace (OnePoint X) := by
  constructor
  intro A ha
  by_cases hi : ∞ ∈ A
  · refine (isClosed_iff_of_mem hi).mpr ((CompactlyCoherentSpace.isClosed_iff _).mpr ?_)
    intro K hk
    have h := (compact_iff hi).mp ha K (KCSpace.isClosed_of_isCompact _ hk) hk
    have hc := (KCSpace.isClosed_of_isCompact _ h).preimage
      (show Continuous (Subtype.val : K → X) from continuous_subtypeVal)
    simpa only [Subtype.preimage_coe_inter_self] using hc
  have hk := isOpenEmbedding_coe.isInducing.isCompact_preimage' ha
    (show A ⊆ range ((↑) : X → OnePoint X) from fun z hz ↦
      by_contra fun hn ↦ hi (OnePoint.notMem_range_coe_iff.mp hn ▸ hz))
  exact (isClosed_iff_of_notMem hi).mpr ⟨KCSpace.isClosed_of_isCompact _ hk, hk⟩

/-- The exact KC criterion. -/
theorem kc_iff : KCSpace (OnePoint X) ↔ KCSpace X ∧ CompactlyCoherentSpace X :=
  ⟨fun _ ↦ ⟨CoreOnePointTransfers.kcSpace_of_onePoint, coherent_of_kc⟩,
    fun ⟨_, _⟩ ↦ kc_of_coherent⟩

/-- Strong KC of the compactification is equivalent to KC there and
compactness of all countably compact subspaces of the original space. -/
theorem strong_iff : StronglyKCSpace (OnePoint X) ↔
    KCSpace (OnePoint X) ∧ ∀ F : Set X, IsCountablyCompact F → IsCompact F := by
  constructor
  · intro h
    exact ⟨kc_of_stronglyKC, fun F hf ↦ (isClosed_image_coe.mp
      (StronglyKCSpace.out _ (hf.image OnePoint.continuous_coe))).2⟩
  rintro ⟨hk, h⟩
  constructor
  intro A ha
  apply KCSpace.isClosed_of_isCompact
  by_cases hi : ∞ ∈ A
  · refine (compact_iff hi).mpr fun K hc hK ↦ h _ ?_
    rw [isOpenEmbedding_coe.isEmbedding.isCountablyCompact_iff, image_preimage_inter]
    exact ha.inter_right (isClosed_image_coe.mpr ⟨hc, hK⟩)
  have hs : A ⊆ range ((↑) : X → OnePoint X) := fun z hz ↦
    by_contra fun hn ↦ hi (OnePoint.notMem_range_coe_iff.mp hn ▸ hz)
  have ht : IsCountablyCompact (((↑) : X → OnePoint X) ⁻¹' A) := by
    rwa [isOpenEmbedding_coe.isEmbedding.isCountablyCompact_iff, image_preimage_eq_of_subset hs]
  have hc := (h _ ht).image OnePoint.continuous_coe
  rwa [image_preimage_eq_of_subset hs] at hc

/-- When every closed countably compact set is compact, strong KC passes
to the compactification exactly in the compactly coherent case. -/
theorem strong_closed_iff
    (h : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F) :
    StronglyKCSpace (OnePoint X) ↔ StronglyKCSpace X ∧ CompactlyCoherentSpace X := by
  constructor
  · intro h
    have : KCSpace (OnePoint X) := kc_of_stronglyKC
    exact ⟨stronglyKC_of_embedding isOpenEmbedding_coe.isEmbedding, coherent_of_kc⟩
  rintro ⟨hs, hc⟩
  have : KCSpace X := kc_of_stronglyKC
  exact strong_iff.mpr ⟨kc_of_coherent, fun F hf ↦ h _ (hs.out _ hf) hf⟩

/-- Strong KC always passes back to the ordinary points. -/
theorem strong_of_onePoint [StronglyKCSpace (OnePoint X)] : StronglyKCSpace X :=
  stronglyKC_of_embedding isOpenEmbedding_coe.isEmbedding

end TopologyByExample.OnePointTests
