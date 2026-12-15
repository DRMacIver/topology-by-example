/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Khalimsky topology at the first uncountable ordinal

The odd ordinals form an uncountable collection of isolated points.
Appending the last point raises the π-character because every countable
collection of ordinary points misses some open tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open KhalimskyOmegaOne

theorem mk_khalimsky : #KhalimskyOmegaOne = ℵ₁ := by
  let e : KhalimskyOmegaOne ≃ Option OmegaOne :=
    ⟨fun p ↦ p.toVal, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_omegaOne, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem mk_khalimskyOpen : #KhalimskyOmegaOneOpen = ℵ₁ := by
  have hs : Function.Surjective KhalimskyOmegaOneOpen.ofOrd := fun x ↦
    (KhalimskyOmegaOneOpen.exists_eq_ofOrd x).imp fun _ h ↦ h.symm
  exact (mk_congr (Equiv.ofBijective _ ⟨KhalimskyOmegaOneOpen.ofOrd_injective, hs⟩)).symm.trans
    mk_omegaOne

theorem cellularity_khalimskyOpen : ℵ₁ ≤ cellularity KhalimskyOmegaOneOpen := by
  let A := {α : OmegaOne | isOdd α}
  have hA : ℵ₁ ≤ #A := by
    rw [aleph_one_le_iff]
    by_contra! hc
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp hc)
    exact (Order.lt_succ β).not_ge ((le_oddAbove _).trans (hβ
      (show oddAbove (Order.succ β) ∈ A from isOdd_oddAbove _)))
  refine hA.trans (mk_le_cellularity_of_isolated
    (KhalimskyOmegaOneOpen.ofOrd_injective.comp (Subtype.val_injective (p := (· ∈ A)))) ?_)
  intro α
  have he := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  change IsOpen ({KhalimskyOmegaOneOpen.ofOrd α.val} : Set KhalimskyOmegaOneOpen)
  rw [← preimage_image_eq {KhalimskyOmegaOneOpen.ofOrd α.val} he.injective, image_singleton]
  exact (isOpen_singleton_of_isOdd α.property).preimage he.continuous

theorem weight_khalimsky : weight KhalimskyOmegaOne ≤ ℵ₁ := by
  have hw : weight KhalimskyOmegaOneOpen ≤ ℵ₁ := weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_khalimskyOpen.le)
    ((character_eq_aleph0_iff.mpr KhalimskyOmegaOneOpen.firstCountableTopology).trans_le
      aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let f := KhalimskyOmegaOneOpen.toX
  have he : IsOpenEmbedding f := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  let T (a : OmegaOne) := tail (evenAbove a)
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨image f '' B ∪ range T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans_eq mk_omegaOne)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact he.isOpenMap _ (hb.isOpen h)
    · exact isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)
  intro x U hx hu
  by_cases h : x = top
  · subst x
    obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
    refine ⟨T a, Or.inr (mem_range_self a), Or.inl rfl, ?_⟩
    rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact hx
    · exact ha _ ((le_evenAbove a).trans_lt h)
  · let y : KhalimskyOmegaOneOpen := ⟨x, h⟩
    obtain ⟨b, h, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' U from hx) (hu.preimage he.continuous)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩

theorem piCharacter_khalimsky : ℵ₁ ≤ piCharacter KhalimskyOmegaOne := by
  have hd : DenseRange ofOrd := by
    rintro ⟨x⟩
    cases x with
    | coe a => exact subset_closure (mem_range_self a)
    | top =>
      refine mem_closure_iff.mpr ?_
      intro U hu hx
      obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
      exact ⟨_, ha _ (Order.lt_succ a), mem_range_self _⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd top
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  obtain ⟨_, ht, b, hb, rfl⟩ := mem_closure_iff.mp hx _
    (isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)) (Or.inl rfl)
  rcases ht with h | ⟨c, h, he⟩
  · exact ofOrd_ne_top b h
  · obtain rfl := ofOrd_injective he
    exact h.not_ge ((ha hb).trans (le_evenAbove a))

theorem mk_tail_khalimsky : #OmegaOneTailKhalimskyOmegaOne = ℵ₁ :=
  mk_tail mk_khalimsky.le

theorem weight_tail_khalimsky : weight OmegaOneTailKhalimskyOmegaOne ≤ ℵ₁ :=
  weight_tail_le weight_khalimsky le_rfl

theorem piCharacter_tail_khalimsky : ℵ₁ ≤ piCharacter OmegaOneTailKhalimskyOmegaOne :=
  piCharacter_khalimsky.trans
    (piCharacter_le_openEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl)

assert_standard_axioms cellularity_khalimskyOpen
assert_standard_axioms mk_tail_khalimsky
assert_standard_axioms weight_tail_khalimsky
assert_standard_axioms piCharacter_tail_khalimsky

end TopologyByExample.Cardinals.Standard
