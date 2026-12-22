/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEndCovers
import Mathlib.Tactic.TypeStar

/-!
# Compact saturated intersections in ordinal sums of spaces

A saturated set meeting the upper summand contains the entire lower
one. Two such sets can meet in exactly the lower summand when the upper
space has a pair of points without a common generalisation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ArtinianEnds.End

variable {Z T : Type*}

private def lift (Z : Type*) (U : Set T) : Set (End Z T) := range low ∪ high '' U

@[simp] private theorem low_lift (x : Z) (U : Set T) : low x ∈ lift Z U :=
  Or.inl (mem_range_self x)

@[simp] private theorem high_lift {x : T} {U : Set T} : high x ∈ lift Z U ↔ x ∈ U := by
  simp [lift]

private theorem lift_inter (U V : Set T) :
    lift Z U ∩ lift Z V = lift Z (U ∩ V) := by
  ext z
  cases z <;> simp

private theorem lift_empty : lift Z (∅ : Set T) = range low := by simp [lift]

variable [TopologicalSpace Z] [TopologicalSpace T]
private theorem compact_lift {U : Set T} (hu : IsCompact U) (hn : U.Nonempty) :
    IsCompact (lift Z U) := by
  obtain ⟨t, ht⟩ := hn
  have he : lift Z U = high '' U ∪ (insert (high t) (range low)) := by
    ext z
    cases z with
    | low z => simp
    | high y =>
      simp only [high_lift, mem_union, mem_image, high.injEq, exists_eq_right, mem_insert_iff,
        mem_range, reduceCtorEq, exists_false, or_false]
      exact ⟨Or.inl, fun h ↦ h.elim id (fun he ↦ he.symm ▸ ht)⟩
  rw [he]
  refine (hu.image high_closed.continuous).union ?_
  refine isCompact_iff_finite_subcover.mpr fun W hw hc ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  refine ⟨{j}, fun z hz ↦ mem_iUnion₂.mpr ⟨j, by simp, ?_⟩⟩
  rcases hz with rfl | ⟨x, rfl⟩
  · exact hj
  exact (hw j).2.2 _ hj _

private theorem saturated_lift {U : Set T} (hu : IsSaturated U) : IsSaturated (lift Z U) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro a ha (z | t) h
  · exact low_lift _ _
  cases a with
  | low z => exact (no_reverse z t (specLE_iff_specializes.mp h)).elim
  | high u =>
    exact high_lift.mpr (isSaturated_iff_forall_specLE.mp hu u (high_lift.mp ha) t
      (specLE_iff_specializes.mpr (high_spec.mp (specLE_iff_specializes.mp h))))

private theorem saturated_low {U : Set Z} (hu : IsSaturated U) :
    IsSaturated (low '' U : Set (End Z T)) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro _ ⟨z, hz, rfl⟩ (y | t) h
  · exact mem_image_of_mem _ (isSaturated_iff_forall_specLE.mp hu z hz y
      (specLE_iff_specializes.mpr (low_spec.mp (specLE_iff_specializes.mp h))))
  exact (no_reverse z t (specLE_iff_specializes.mp h)).elim

private theorem alternatives {K : Set (End Z T)} (hk : IsCompact K) (hs : IsSaturated K) :
    (∃ U : Set Z, IsCompact U ∧ IsSaturated U ∧ K = low '' U) ∨
      ∃ V : Set T, IsCompact V ∧ IsSaturated V ∧ K = lift Z V := by
  rcases (high ⁻¹' K).eq_empty_or_nonempty with he | ⟨t, ht⟩
  · have h : K = low '' (low ⁻¹' K) := by
      refine Subset.antisymm ?_ (image_preimage_subset _ _)
      rintro (z | u) hz
      · exact ⟨z, hz, rfl⟩
      exact (he ▸ (show u ∈ high ⁻¹' K from hz) : u ∈ (∅ : Set T)).elim
    refine Or.inl ⟨low ⁻¹' K, low_open.isEmbedding.isCompact_iff.mpr (h ▸ hk),
      isSaturated_iff_forall_specLE.mpr ?_, h⟩
    exact fun z hz y hy ↦ isSaturated_iff_forall_specLE.mp hs _ hz _ (hy.map low_open.continuous)
  refine Or.inr ⟨high ⁻¹' K, high_closed.isCompact_preimage hk,
    isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · exact fun z hz y hy ↦ isSaturated_iff_forall_specLE.mp hs _ hz _ (hy.map high_closed.continuous)
  ext z
  cases z with
  | high t => simp
  | low z =>
    exact iff_of_true (isSaturated_iff_forall_specLE.mp hs _ ht _
      (specLE_iff_specializes.mpr (across z t))) (low_lift _ _)

/-- Coherence of an ordinal sum requires both summands coherent. In addition
either the lower summand is compact or each pair of points in the upper
summand has a common generalisation. -/
theorem coherent_iff : CoherentSpace (End Z T) ↔ CoherentSpace Z ∧ CoherentSpace T ∧
    (CompactSpace Z ∨ ∀ s t : T, ∃ u, u ⤳ s ∧ u ⤳ t) := by
  constructor
  · intro h
    refine ⟨⟨fun U V hu hsu hv hsv ↦ ?_⟩, ⟨fun U V hu hsu hv hsv ↦ ?_⟩, ?_⟩
    · rw [(low_open (T := T)).isEmbedding.isCompact_iff, image_inter low_open.injective]
      exact h.isCompact_inter _ _ (hu.image low_open.continuous) (saturated_low hsu)
        (hv.image low_open.continuous) (saturated_low hsv)
    · rcases (U ∩ V).eq_empty_or_nonempty with he | ⟨t, ht, ht'⟩
      · rw [he]; exact isCompact_empty
      have hk := h.isCompact_inter _ _ (compact_lift hu ⟨t, ht⟩) (saturated_lift hsu)
        (compact_lift hv ⟨t, ht'⟩) (saturated_lift hsv)
      rw [lift_inter] at hk
      simpa only [show high ⁻¹' lift Z (U ∩ V) = U ∩ V by ext; simp] using
        high_closed.isCompact_preimage hk
    refine or_iff_not_imp_left.mpr fun hc s t ↦ ?_
    by_contra hn
    have hd : saturation {s} ∩ saturation {t} = ∅ := by
      refine eq_empty_of_forall_notMem fun u h ↦ hn ⟨u, ?_, ?_⟩
      · simpa [saturation_singleton_eq, specLE_iff_specializes] using h.1
      simpa [saturation_singleton_eq, specLE_iff_specializes] using h.2
    have hk := h.isCompact_inter _ _
      (compact_lift (isCompact_saturation_singleton s) ⟨_, mem_saturation_singleton s⟩)
      (saturated_lift (isSaturated_saturation _))
      (compact_lift (isCompact_saturation_singleton t) ⟨_, mem_saturation_singleton t⟩)
      (saturated_lift (isSaturated_saturation _))
    rw [lift_inter, hd, lift_empty] at hk
    apply hc
    rwa [← isCompact_univ_iff, (low_open (T := T)).isEmbedding.isCompact_iff, image_univ]
  rintro ⟨hz, ht, hc⟩
  refine ⟨fun K L hk hsk hl hsl ↦ ?_⟩
  rcases alternatives hk hsk with ⟨U, hu, hs, rfl⟩ | ⟨U, hu, hs, rfl⟩ <;>
    rcases alternatives hl hsl with ⟨V, hv, hs', rfl⟩ | ⟨V, hv, hs', rfl⟩
  · rw [← image_inter low_open.injective]
    exact (hz.isCompact_inter _ _ hu hs hv hs').image low_open.continuous
  · rwa [inter_eq_left.mpr (by rintro _ ⟨z, _, rfl⟩; exact low_lift _ _)]
  · rwa [inter_eq_right.mpr (by rintro _ ⟨z, _, rfl⟩; exact low_lift _ _)]
  rw [lift_inter]
  rcases (U ∩ V).eq_empty_or_nonempty with he | hn
  · rw [he, lift_empty]
    rcases hc with hc | hc
    · simpa using (isCompact_univ (X := Z)).image (low_open (T := T)).continuous
    rcases U.eq_empty_or_nonempty with rfl | ⟨s, hsu⟩
    · rwa [lift_empty] at hk
    rcases V.eq_empty_or_nonempty with rfl | ⟨t, htv⟩
    · rwa [lift_empty] at hl
    obtain ⟨u, hus, hut⟩ := hc s t
    exact ((show (U ∩ V).Nonempty from ⟨u,
      isSaturated_iff_forall_specLE.mp hs _ hsu _ (specLE_iff_specializes.mpr hus),
      isSaturated_iff_forall_specLE.mp
        hs' _ htv _ (specLE_iff_specializes.mpr hut)⟩).ne_empty he).elim
  exact compact_lift (ht.isCompact_inter _ _ hu hs hv hs') hn

end TopologyByExample.ArtinianEnds.End
