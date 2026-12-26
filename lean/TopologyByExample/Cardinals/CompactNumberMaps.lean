/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers

/-!
# Compact covers and cofinal families under maps, sums and products

Closed embeddings, compact-covering maps and retractions control both invariants.
For sums and for nonempty binary products the value is the larger of the two
values on the factors. Compact covering number also decreases under arbitrary
continuous surjections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Function Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A continuous image of a compact cover is a compact cover of the image. -/
theorem compactCoveringNumber_le_of_continuous_surjective (hf : Continuous f)
    (hs : Surjective f) : compactCoveringNumber Y ≤ compactCoveringNumber X := by
  have hk := aleph0_le_compactCoveringNumber X
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hk).mp le_rfl
  refine (compactCoveringNumber_le_iff hk).mpr
    ⟨Set.image f '' C, ?_, ?_, mk_image_le.trans hm⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact (hc K hK).image hf
  rw [sUnion_image, ← image_iUnion₂, ← sUnion_eq_biUnion, hcov, image_univ_of_surjective hs]

/-- It suffices for every compact set in the target to be covered by the
image of one compact set in the source. -/
theorem compactCofinality_le_of_compactCovering (hf : Continuous f)
    (hc : ∀ K : Set Y, IsCompact K → ∃ A : Set X, IsCompact A ∧ K ⊆ f '' A) :
    compactCofinality Y ≤ compactCofinality X := by
  have hk := aleph0_le_compactCofinality X
  obtain ⟨C, hC, hco, hm⟩ := (compactCofinality_le_iff hk).mp le_rfl
  refine (compactCofinality_le_iff hk).mpr ⟨Set.image f '' C, ?_, ?_, mk_image_le.trans hm⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact (hC K hK).image hf
  intro K hK
  obtain ⟨A, ha, hs⟩ := hc K hK
  obtain ⟨B, hb, hAB⟩ := hco A ha
  exact ⟨_, mem_image_of_mem _ hb, hs.trans (image_mono hAB)⟩

/-- A section lifts every compact subset of the codomain. -/
theorem compactCofinality_le_of_section {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (hs : RightInverse g f) : compactCofinality Y ≤ compactCofinality X :=
  compactCofinality_le_of_compactCovering hf fun _ hK ↦
    ⟨_, hK.image hg, fun y hy ↦ ⟨_, mem_image_of_mem g hy, hs y⟩⟩

/-- Compact covers pull back along closed embeddings. -/
theorem compactCoveringNumber_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) :
    compactCoveringNumber X ≤ compactCoveringNumber Y := by
  have hk := aleph0_le_compactCoveringNumber Y
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff hk).mp le_rfl
  refine (compactCoveringNumber_le_iff hk).mpr
    ⟨Set.preimage f '' C, ?_, ?_, mk_image_le.trans hm⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact hf.isCompact_preimage (hc K hK)
  rw [sUnion_image, ← preimage_sUnion, hcov, preimage_univ]

/-- A closed embedding pulls a cofinal compact family back to one. -/
theorem compactCofinality_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) :
    compactCofinality X ≤ compactCofinality Y := by
  have hk := aleph0_le_compactCofinality Y
  obtain ⟨C, hc, hco, hm⟩ := (compactCofinality_le_iff hk).mp le_rfl
  refine (compactCofinality_le_iff hk).mpr ⟨Set.preimage f '' C, ?_, ?_, mk_image_le.trans hm⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact hf.isCompact_preimage (hc K hK)
  intro A ha
  obtain ⟨K, hK, hs⟩ := hco _ (ha.image hf.continuous)
  exact ⟨_, mem_image_of_mem _ hK, image_subset_iff.mp hs⟩

/-- Compact covering number is invariant under homeomorphisms. -/
theorem compactCoveringNumber_homeomorph (e : X ≃ₜ Y) :
    compactCoveringNumber X = compactCoveringNumber Y :=
  le_antisymm (compactCoveringNumber_le_of_isClosedEmbedding e.isClosedEmbedding)
    (compactCoveringNumber_le_of_isClosedEmbedding e.symm.isClosedEmbedding)

/-- Compact cofinality is invariant under homeomorphisms. -/
theorem compactCofinality_homeomorph (e : X ≃ₜ Y) :
    compactCofinality X = compactCofinality Y :=
  le_antisymm (compactCofinality_le_of_isClosedEmbedding e.isClosedEmbedding)
    (compactCofinality_le_of_isClosedEmbedding e.symm.isClosedEmbedding)

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact covering number of a disjoint sum. -/
theorem compactCoveringNumber_sum :
    compactCoveringNumber (X ⊕ Y) = max (compactCoveringNumber X) (compactCoveringNumber Y) := by
  have hx := aleph0_le_compactCoveringNumber X
  have hy := aleph0_le_compactCoveringNumber Y
  refine le_antisymm ((compactCoveringNumber_le_iff (hx.trans (le_max_left _ _))).mpr ?_)
    (max_le (compactCoveringNumber_le_of_isClosedEmbedding IsClosedEmbedding.inl)
      (compactCoveringNumber_le_of_isClosedEmbedding IsClosedEmbedding.inr))
  obtain ⟨C, hc, hX, hm⟩ := (compactCoveringNumber_le_iff hx).mp le_rfl
  obtain ⟨D, hd, hY, hn⟩ := (compactCoveringNumber_le_iff hy).mp le_rfl
  refine ⟨Set.image Sum.inl '' C ∪ Set.image Sum.inr '' D, ?_, eq_univ_of_forall ?_,
    (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hm) (mk_image_le.trans hn)).trans_eq
      (Cardinal.add_eq_max hx))⟩
  · rintro _ (⟨K, hK, rfl⟩ | ⟨K, hK, rfl⟩)
    · exact (hc K hK).image continuous_inl
    · exact (hd K hK).image continuous_inr
  rintro (x | y)
  · obtain ⟨K, hK, hxK⟩ := mem_sUnion.mp (hX.symm ▸ mem_univ x : x ∈ ⋃₀ C)
    exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ hK), mem_image_of_mem _ hxK⟩
  · obtain ⟨K, hK, hyK⟩ := mem_sUnion.mp (hY.symm ▸ mem_univ y : y ∈ ⋃₀ D)
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hK), mem_image_of_mem _ hyK⟩

/-- The two traces of a compact subset of a disjoint sum are compact. -/
theorem compactCofinality_sum :
    compactCofinality (X ⊕ Y) = max (compactCofinality X) (compactCofinality Y) := by
  have hx := aleph0_le_compactCofinality X
  have hy := aleph0_le_compactCofinality Y
  refine le_antisymm ((compactCofinality_le_iff (hx.trans (le_max_left _ _))).mpr ?_)
    (max_le (compactCofinality_le_of_isClosedEmbedding IsClosedEmbedding.inl)
      (compactCofinality_le_of_isClosedEmbedding IsClosedEmbedding.inr))
  obtain ⟨C, hc, hX, hm⟩ := (compactCofinality_le_iff hx).mp le_rfl
  obtain ⟨D, hd, hY, hn⟩ := (compactCofinality_le_iff hy).mp le_rfl
  let F (p : C × D) : Set (X ⊕ Y) := Sum.inl '' p.1.val ∪ Sum.inr '' p.2.val
  refine ⟨range F, forall_mem_range.mpr fun p ↦ ((hc _ p.1.property).image continuous_inl).union
    ((hd _ p.2.property).image continuous_inr), ?_, mk_range_le.trans ?_⟩
  · intro A ha
    obtain ⟨K, hK, hk⟩ := hX _ (IsClosedEmbedding.inl.isCompact_preimage ha)
    obtain ⟨L, hL, hl⟩ := hY _ (IsClosedEmbedding.inr.isCompact_preimage ha)
    refine ⟨_, mem_range_self (f := F) (⟨K, hK⟩, ⟨L, hL⟩), ?_⟩
    rintro (x | y) hz
    · exact Or.inl (mem_image_of_mem _ (hk hz))
    · exact Or.inr (mem_image_of_mem _ (hl hz))
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hm hn).trans_eq (Cardinal.mul_eq_max hx hy)

/-- Products of compact covers give a compact cover, even for empty factors. -/
theorem compactCoveringNumber_prod_le :
    compactCoveringNumber (X × Y) ≤ max (compactCoveringNumber X) (compactCoveringNumber Y) := by
  have hx := aleph0_le_compactCoveringNumber X
  have hy := aleph0_le_compactCoveringNumber Y
  obtain ⟨C, hc, hX, hm⟩ := (compactCoveringNumber_le_iff hx).mp le_rfl
  obtain ⟨D, hd, hY, hn⟩ := (compactCoveringNumber_le_iff hy).mp le_rfl
  let F (p : C × D) := p.1.val ×ˢ p.2.val
  refine (compactCoveringNumber_le_iff (hx.trans (le_max_left _ _))).mpr
    ⟨range F, forall_mem_range.mpr fun p ↦ (hc _ p.1.property).prod (hd _ p.2.property),
      eq_univ_of_forall fun p ↦ ?_, mk_range_le.trans ?_⟩
  · obtain ⟨K, hK, hxK⟩ := mem_sUnion.mp (hX.symm ▸ mem_univ p.1 : p.1 ∈ ⋃₀ C)
    obtain ⟨L, hL, hyL⟩ := mem_sUnion.mp (hY.symm ▸ mem_univ p.2 : p.2 ∈ ⋃₀ D)
    exact mem_sUnion.mpr ⟨_, mem_range_self (f := F) (⟨K, hK⟩, ⟨L, hL⟩), hxK, hyL⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hm hn).trans_eq (Cardinal.mul_eq_max hx hy)

/-- Each compact set in a product lies in the rectangle of its projections. -/
theorem compactCofinality_prod_le :
    compactCofinality (X × Y) ≤ max (compactCofinality X) (compactCofinality Y) := by
  have hx := aleph0_le_compactCofinality X
  have hy := aleph0_le_compactCofinality Y
  obtain ⟨C, hc, hX, hm⟩ := (compactCofinality_le_iff hx).mp le_rfl
  obtain ⟨D, hd, hY, hn⟩ := (compactCofinality_le_iff hy).mp le_rfl
  let F (p : C × D) := p.1.val ×ˢ p.2.val
  refine (compactCofinality_le_iff (hx.trans (le_max_left _ _))).mpr
    ⟨range F, forall_mem_range.mpr fun p ↦ (hc _ p.1.property).prod (hd _ p.2.property),
      ?_, mk_range_le.trans ?_⟩
  · intro A ha
    obtain ⟨K, hK, hk⟩ := hX _ (ha.image continuous_fst)
    obtain ⟨L, hL, hl⟩ := hY _ (ha.image continuous_snd)
    exact ⟨_, mem_range_self (f := F) (⟨K, hK⟩, ⟨L, hL⟩),
      fun p hp ↦ ⟨hk (mem_image_of_mem _ hp), hl (mem_image_of_mem _ hp)⟩⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hm hn).trans_eq (Cardinal.mul_eq_max hx hy)

/-- A nonempty product has the larger compact covering number. -/
theorem compactCoveringNumber_prod [Nonempty X] [Nonempty Y] :
    compactCoveringNumber (X × Y) = max (compactCoveringNumber X) (compactCoveringNumber Y) :=
  le_antisymm (compactCoveringNumber_prod_le X Y) (max_le
    (compactCoveringNumber_le_of_continuous_surjective continuous_fst Prod.fst_surjective)
    (compactCoveringNumber_le_of_continuous_surjective continuous_snd Prod.snd_surjective))

/-- A nonempty product has the larger compact cofinality. -/
theorem compactCofinality_prod [Nonempty X] [Nonempty Y] :
    compactCofinality (X × Y) = max (compactCofinality X) (compactCofinality Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact le_antisymm (compactCofinality_prod_le X Y) (max_le
    (compactCofinality_le_of_section continuous_fst
      (continuous_id.prodMk (continuous_const (y := y))) fun _ ↦ rfl)
    (compactCofinality_le_of_section continuous_snd
      ((continuous_const (y := x)).prodMk continuous_id) fun _ ↦ rfl))

end TopologyByExample.Cardinals
