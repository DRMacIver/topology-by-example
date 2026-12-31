/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.AlphaMatrices

/-!
# Cofinal families of countable sets below the bounding number

Assume that every α₂ space is α₁. For each set of size less than 𝔟 the cofinality
of the poset of countable subsets differs from 𝔟. Indeed, given a cofinal family of
size 𝔟 with no smaller cofinal subfamily, choose at each step a countable set escaping
all earlier members. This contradicts the restriction on lists of countable sets.

When 𝔟 = 𝔠 this gives cofinal families of size strictly less than 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha

open Cardinal Set CardinalCharacteristics

/-- A family cofinal among the countable subsets of a set. -/
@[expose] def CoversCountable {X : Type} (S : Set X) (F : Set (Set X)) : Prop :=
  (∀ D ∈ F, D ⊆ S ∧ D.Countable) ∧
    ∀ D ⊆ S, D.Countable → ∃ C ∈ F, D ⊆ C

variable {X : Type} {S : Set X}

private theorem empty_family (hs : S = ∅) :
    ∃ G, CoversCountable S G ∧ #G < boundingNumber := by
  subst S
  refine ⟨{∅}, ⟨?_, fun D hD _ ↦ ⟨∅, rfl, hD⟩⟩, ?_⟩
  · rintro _ rfl
    exact ⟨Subset.rfl, countable_empty⟩
  · simpa using one_lt_aleph0.trans aleph0_lt_boundingNumber

/-- Under the implication from α₂ to α₁, cofinality at most 𝔟 can be improved to
cofinality less than 𝔟 on every set of size less than 𝔟. -/
theorem CoversCountable.shrink {F : Set (Set X)} (h : CoversCountable S F)
    (ha : ∀ (Y : Type) [TopologicalSpace Y], Space .two Y → Space .one Y)
    (hs : #S < boundingNumber) (hf : #F ≤ boundingNumber) :
    ∃ G, CoversCountable S G ∧ #G < boundingNumber := by
  classical
  rcases hf.eq_or_lt with hfe | hlt
  swap
  · exact ⟨F, h, hlt⟩
  rcases S.eq_empty_or_nonempty with he | he
  · exact empty_family he
  have : Nonempty S := he.to_subtype
  let e : BoundingIndex ≃ F := (Cardinal.eq.mp (cardinal_boundingIndex.trans hfe.symm)).some
  by_contra hn
  have havoid (a : BoundingIndex) :
      ∃ f : ℕ → S, ∀ b < a, ¬Subtype.val '' range f ⊆ (e b).val := by
    by_contra! hno
    let G := (fun b ↦ (e b).val) '' Iio a
    refine hn ⟨G, ⟨?_, fun D hd hD ↦ ?_⟩,
      mk_image_le.trans_lt (cardinal_initial_boundingIndex a)⟩
    · rintro _ ⟨b, -, rfl⟩
      exact h.1 _ (e b).property
    obtain ⟨f, hh⟩ := countable_iff_exists_subset_range.mp
      (hD.preimage (Subtype.val_injective (p := (· ∈ S))))
    obtain ⟨b, hb, hb'⟩ := hno f
    exact ⟨_, ⟨b, hb, rfl⟩, fun x hx ↦ hb' ⟨⟨x, hd hx⟩, hh hx, rfl⟩⟩
  choose u hu using havoid
  have hsmall (D : Set S) (hd : D.Countable) :
      #{a | range (u a) ⊆ D} < boundingNumber := by
    obtain ⟨C, hc, hh⟩ := h.2 _ (image_subset_range _ _ |>.trans (by simp)) (hd.image Subtype.val)
    obtain ⟨b, hb⟩ := e.surjective ⟨C, hc⟩
    refine (mk_le_mk_of_subset ?_).trans_lt (mk_Iic_boundingIndex_lt b)
    intro a ha
    refine le_of_not_gt fun hba ↦ hu a b hba ?_
    rw [hb]
    exact (image_mono ha).trans hh
  obtain ⟨Y, _, -, h₂, h₁⟩ := exists_two_not_one_of_countable_subsets hs u hsmall
  exact h₁ (ha Y h₂)

/-- Countable subsets of any set of size less than 𝔟 have a cofinal family of size
at most the continuum. -/
theorem exists_cover_continuum (hs : #S < boundingNumber) :
    ∃ F, CoversCountable S F ∧ #F ≤ 𝔠 := by
  rcases S.eq_empty_or_nonempty with he | he
  · obtain ⟨G, hg, hG⟩ := empty_family he
    exact ⟨G, hg, hG.le.trans boundingNumber_le_continuum⟩
  have : Nonempty S := he.to_subtype
  let C (f : ℕ → S) : Set X := Subtype.val '' range f
  refine ⟨range C, ⟨?_, fun D hd hD ↦ ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact ⟨by rintro _ ⟨x, -, rfl⟩; exact x.property, (countable_range f).image _⟩
  · obtain ⟨f, hh⟩ := countable_iff_exists_subset_range.mp
      (hD.preimage (Subtype.val_injective (p := (· ∈ S))))
    exact ⟨_, mem_range_self f, fun x hx ↦ ⟨⟨x, hd hx⟩, hh hx, rfl⟩⟩
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right (hs.le.trans boundingNumber_le_continuum)).trans
    continuum_power_aleph0.le

end TopologyByExample.Alpha
