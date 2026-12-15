/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne
public import TopologyByExample.Spaces.CohenModifiedPlank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countable ordinal wedge and Cohen's modified plank

Ordinary points are dense but no countable set of them accumulates at
the common endpoint of the wedge, or at any point of the top edge of
the plank. The diagonal of the modified plank is closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

section Wedge

open CountableWedgeOmegaOne

/-- The wedge has one apex and countably many copies of the countable ordinals. -/
theorem mk_countableWedge : #CountableWedgeOmegaOne = ℵ₁ := by
  let f : Option (ℕ × OmegaOne) ≃ CountableWedgeOmegaOne :=
    { toFun := fun p ↦ match p with
        | none => apex
        | some (n, a) => pt n a
      invFun := fun x ↦ match x with
        | apex => none
        | pt n a => some (n, a)
      left_inv := by rintro (_ | ⟨n, a⟩) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [← mk_congr f, mk_option, mk_prod, lift_id, lift_id, mk_nat, mk_omegaOne,
    Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero,
    add_eq_max aleph0_lt_aleph_one.le, max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

/-- The common tails give a local base at the apex. -/
theorem character_countableWedge : character CountableWedgeOmegaOne ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  rintro (⟨n, a⟩ | _)
  · obtain ⟨B, ho, hr, hs⟩ := (character_le_iff aleph0_lt_aleph_one.le).mp
      ((character_le_weight _).trans weight_omegaOne) a
    refine ⟨image (pt n) '' B, ?_, ?_, mk_image_le.trans hs⟩
    · rintro _ ⟨b, hb, rfl⟩
      exact ⟨isOpen_image_pt n (ho b hb).1, mem_image_of_mem _ (ho b hb).2⟩
    · intro U hu hx
      obtain ⟨b, hb, hs⟩ := hr _ (hu.preimage (continuous_pt n)) hx
      exact ⟨_, mem_image_of_mem _ hb, image_subset_iff.mpr hs⟩
  · refine ⟨range apexNbhd, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨isOpen_apexNbhd i, apex_mem_apexNbhd i⟩
    · intro U ho hx
      obtain ⟨i, hi⟩ := hasAntitoneBasis_nhds_apex.mem_iff.mp (ho.mem_nhds hx)
      exact ⟨_, mem_range_self i, hi⟩

/-- The union of the local bases has cardinality at most ℵ₁. -/
theorem weight_countableWedge : weight CountableWedgeOmegaOne ≤ ℵ₁ :=
  weight_le_of_card_character ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_countableWedge.le)
    character_countableWedge

/-- Any countable subset of the ordinary arms misses some common tail. -/
theorem piCharacter_countableWedge : ℵ₁ ≤ piCharacter CountableWedgeOmegaOne := by
  let f (x : ℕ × OmegaOne) := pt x.1 x.2
  have hd : DenseRange f := by
    rintro (⟨n, a⟩ | _)
    · exact subset_closure (mem_range_self (f := f) (n, a))
    · refine mem_closure_iff.mpr ?_
      intro U ho hx
      obtain ⟨i, hi⟩ := (CountableWedgeOmegaOne.isOpen_iff.mp ho).2 hx
      exact ⟨_, hi 0 _ (Order.lt_succ i), mem_range_self (f := f) (0, Order.succ i)⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd apex
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image Prod.snd)
  obtain ⟨_, hp, s, hS, rfl⟩ := mem_closure_iff.mp hx _
    (isOpen_apexNbhd b) (apex_mem_apexNbhd b)
  exact (pt_mem_apexNbhd b s.1 s.2 |>.mp hp).not_ge (hb (mem_image_of_mem _ hS))

end Wedge

section Cohen

open CohenModifiedPlank

/-- Add isolated singletons to a base for the unmodified product. -/
theorem weight_cohen : weight CohenModifiedPlank ≤ ℵ₁ := by
  have hw : weight (OmegaOne × WithTop OmegaOne) ≤ ℵ₁ := by
    rw [weight_prod, ← weight_homeomorph OmegaOnePlusOne.homeomorphWithTop]
    exact max_le weight_omegaOne weight_omegaOnePlusOne
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let I := {x : CohenModifiedPlank | (toProd x).2 ≠ ⊤}
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(preimage toProd '' B) ∪ ((fun x ↦ {x}) '' I), ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_image_le.trans ((mk_set_le I).trans
      CohenModifiedPlank.cardinality.le))).trans_eq (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact (hb.isOpen h).preimage continuous_toProd
    · exact CohenModifiedPlank.isOpen_singleton hx
  intro x U hx hu
  by_cases h : (toProd x).2 = ⊤
  · have hm := hu.mem_nhds hx
    rw [nhds_of_top h, Filter.mem_comap] at hm
    obtain ⟨V, hv, hsub⟩ := hm
    obtain ⟨b, hb, hxb, hbs⟩ := hb.mem_nhds_iff.mp hv
    exact ⟨_, Or.inl (mem_image_of_mem _ hb), hxb, (preimage_mono hbs).trans hsub⟩
  exact ⟨_, Or.inr (mem_image_of_mem _ h), mem_singleton x, singleton_subset_iff.mpr hx⟩

/-- A countable set of isolated points is closed, while all of them together are dense. -/
theorem piCharacter_cohen : ℵ₁ ≤ piCharacter CohenModifiedPlank := by
  let f (x : OmegaOne × OmegaOne) := toProd.symm (x.1, (x.2 : WithTop OmegaOne))
  have hd : DenseRange f := by
    intro x
    by_cases he : (toProd x).2 = ⊤
    · have hx : x = edge (toProd x).1 := toProd.injective (Prod.ext rfl he)
      rw [hx]
      refine mem_closure_iff.mpr ?_
      intro U ho hu
      obtain ⟨L, γ, hs⟩ := exists_rectangle_subset _ (ho.mem_nhds hu)
      refine ⟨_, hs ?_, mem_range_self (f := f) ((toProd x).1, Order.succ γ)⟩
      exact ⟨L.mem, WithTop.coe_lt_coe.mpr (Order.lt_succ γ)⟩
    obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp he
    exact subset_closure ⟨((toProd x).1, b), toProd.injective (Prod.ext rfl hb)⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd (edge ⊥)
  have hi : ∀ x ∈ f '' S, (toProd x).2 ≠ ⊤ := by
    rintro _ ⟨p, _, rfl⟩
    exact WithTop.coe_ne_top
  rw [(isClosed_of_countable_interior
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image _) hi).closure_eq] at hx
  exact hi _ hx rfl

/-- No point of the top edge is a Gδ point. -/
theorem pseudocharacter_cohen : ℵ₁ ≤ pseudocharacter CohenModifiedPlank := by
  rw [aleph_one_le_iff]
  by_contra! hc
  exact not_isGδ_singleton_edge ⊥
    (pseudocharacter_eq_aleph0_iff.mp (le_antisymm hc (aleph0_le_pseudocharacter _)) _)

/-- The graph of the inclusion ω₁ → ω₁+1 is closed and consists of isolated points. -/
theorem extent_cohen : ℵ₁ ≤ extent CohenModifiedPlank := by
  let f (x : OmegaOne) := toProd.symm (x, (x : WithTop OmegaOne))
  have hi : Function.Injective f := fun _ _ h ↦ congrArg (fun x ↦ (toProd x).1) h
  rw [← mk_omegaOne, ← mk_range_eq f hi]
  apply mk_le_extent
  · have he : range f = {x : CohenModifiedPlank | ((toProd x).1 : WithTop OmegaOne) =
        (toProd x).2} := by
      ext x
      exact ⟨by rintro ⟨a, rfl⟩; rfl, fun h ↦ ⟨(toProd x).1, toProd.injective (Prod.ext rfl h)⟩⟩
    rw [he]
    exact isClosed_eq (WithTop.continuous_coe.comp continuous_toProd.fst) continuous_toProd.snd
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, rfl⟩
    refine ⟨{f a}, CohenModifiedPlank.isOpen_singleton WithTop.coe_ne_top, ?_⟩
    simp

end Cohen

assert_standard_axioms weight_countableWedge
assert_standard_axioms piCharacter_countableWedge
assert_standard_axioms weight_cohen
assert_standard_axioms piCharacter_cohen
assert_standard_axioms extent_cohen

end TopologyByExample.Cardinals.Standard
