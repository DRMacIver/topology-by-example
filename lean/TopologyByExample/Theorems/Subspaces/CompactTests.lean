/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.KCSquare
import Mathlib.Topology.LocalAtTarget

/-!
# Compact tests on subspaces

A compact test in a subspace gives one in the ambient space. In the other
direction, a closed embedding restricts compact test sets and test maps
by taking preimages. This also works for a countable sequence of tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

open CompactTests

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Compact subsets of a subspace of a KC space are closed. -/
theorem kc [KCSpace X] (hf : IsEmbedding f) : KCSpace Y := by
  constructor
  intro A ha
  have hc := KCSpace.isClosed_of_isCompact _ (ha.image hf.continuous)
  simpa only [hf.injective.preimage_image] using hc.preimage hf.continuous

/-- The square of the embedding gives the same inheritance result for KC squares. -/
theorem kcSquare [h : KCSquare X] (hf : IsEmbedding f) : KCSquare Y := by
  have := h.kc
  exact ⟨kc (hf.prodMap hf)⟩

/-- Testing Hausdorffness on compact subspaces is hereditary. -/
theorem kOneHausdorff [KOneHausdorff X] (hf : IsEmbedding f) : KOneHausdorff Y := by
  constructor
  intro K hk
  have := KOneHausdorff.out _ (hk.image hf.continuous)
  exact (hf.homeomorphImage K).isEmbedding.t2Space

/-- A compact Hausdorff test map into the subspace has closed range. -/
theorem weakHausdorff [WeakHausdorffSpace X] (hf : IsEmbedding f) : WeakHausdorffSpace Y := by
  constructor
  intro K _ _ _ g hg
  have hc := WeakHausdorffSpace.isClosed_range (hf.continuous.comp hg)
  rw [range_comp] at hc
  simpa only [hf.injective.preimage_image] using hc.preimage hf.continuous

/-- Closed embeddings preserve hemicompactness in the reverse direction. -/
theorem hemicompact [h : Hemicompact X] (hf : IsClosedEmbedding f) : Hemicompact Y := by
  obtain ⟨K, hk, hc⟩ := h.out
  refine ⟨fun n ↦ f ⁻¹' K n, fun n ↦ hf.isCompact_preimage (hk n), fun A ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc _ (ha.image hf.continuous)
  exact ⟨n, image_subset_iff.mp hn⟩

private theorem closed_trace (hf : IsClosedEmbedding f) {A : Set Y} {K : Set X}
    (h : IsClosed ((Subtype.val : (f ⁻¹' K) → Y) ⁻¹' A)) :
    IsClosed ((Subtype.val : K → X) ⁻¹' (f '' A)) := by
  have eq : K.restrictPreimage f '' ((Subtype.val : (f ⁻¹' K) → Y) ⁻¹' A) =
      (Subtype.val : K → X) ⁻¹' (f '' A) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y, hy, rfl⟩
    · rintro ⟨y, hy, he⟩
      exact ⟨⟨y, show f y ∈ K from he.symm ▸ x.property⟩, hy, Subtype.ext he⟩
  rw [← eq]
  exact (hf.restrictPreimage K).isClosedMap _ h

private theorem closed_of_image (hf : IsClosedEmbedding f) {A : Set Y}
    (ha : IsClosed (f '' A)) : IsClosed A := by
  simpa only [hf.injective.preimage_image] using ha.preimage hf.continuous

/-- Restricting the compact tests for compact coherence. -/
theorem kOne [CompactlyCoherentSpace X] (hf : IsClosedEmbedding f) :
    CompactlyCoherentSpace Y := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A ha
  apply closed_of_image hf
  exact (CompactlyCoherentSpace.isClosed_iff _).mpr fun _ hk ↦
    closed_trace hf (ha _ (hf.isCompact_preimage hk))

/-- Restricting compact Hausdorff subspaces as tests. -/
theorem kThree [h : KThree X] (hf : IsClosedEmbedding f) : KThree Y := by
  constructor
  intro A ha
  apply closed_of_image hf
  exact h.out _ fun K hk _ ↦ closed_trace hf (ha _ (hf.isCompact_preimage hk)
    (hf.isEmbedding.restrictPreimage K).t2Space)

/-- A compact exhaustion detecting closedness restricts to the closed subspace.
The parameter records whether Hausdorffness is required on the stages. -/
theorem kOmega {b : Bool} [h : KOmega b X] (hf : IsClosedEmbedding f) : KOmega b Y := by
  obtain ⟨K, hm, hk, ht, hu, hd⟩ := h.out
  refine ⟨fun n ↦ f ⁻¹' K n, fun _ _ hle ↦ preimage_mono (hm hle),
    fun n ↦ hf.isCompact_preimage (hk n), ?_, ?_, ?_⟩
  · intro hb n
    have := ht hb n
    exact (hf.isEmbedding.restrictPreimage (K n)).t2Space
  · rw [← preimage_iUnion, hu, preimage_univ]
  · intro A ha
    exact closed_of_image hf (hd _ fun n ↦ closed_trace hf (ha n))

universe u

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] {e : B → A}

/-- Postcomposition with an injection preserves coincidence sets exactly. -/
theorem kTwoHausdorff [h : KTwoHausdorff A] (he : IsEmbedding e) : KTwoHausdorff B := by
  constructor
  intro K _ _ _ g f hg hf
  simpa only [Function.comp_apply, he.injective.eq_iff] using
    h.out K _ _ (he.continuous.comp hg) (he.continuous.comp hf)

/-- Restrict a compact Hausdorff test map to the closed preimage of the embedded space. -/
theorem kTwo [CompactlyGeneratedSpace A] (he : IsClosedEmbedding e) :
    CompactlyGeneratedSpace B := by
  apply compactlyGeneratedSpace_of_isClosed
  intro S hs
  apply closed_of_image he
  apply CompactlyGeneratedSpace.isClosed'
  intro K _ _ _ g hg
  let P := g ⁻¹' range e
  have hp : IsClosed P := he.isClosed_range.preimage hg
  have : CompactSpace P := isCompact_iff_compactSpace.mp hp.isCompact
  let d : P → B := he.isEmbedding.toHomeomorph.symm ∘ (range e).restrictPreimage g
  have hd : Continuous d :=
    he.isEmbedding.toHomeomorph.symm.continuous.comp hg.restrictPreimage
  have hde (x : P) : e (d x) = g x :=
    congrArg Subtype.val (he.isEmbedding.toHomeomorph.apply_symm_apply _)
  have eq : Subtype.val '' (d ⁻¹' S) = g ⁻¹' (e '' S) := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨d y, hy, hde y⟩
    · rintro ⟨y, hy, heq⟩
      let z : P := ⟨x, y, heq⟩
      have hz : d z = y := he.injective ((hde z).trans heq.symm)
      exact ⟨z, show d z ∈ S from hz.symm ▸ hy, rfl⟩
  rw [← eq]
  exact hp.isClosedMap_subtypeVal _ (hs P d hd)

end TopologyByExample.Subspaces
