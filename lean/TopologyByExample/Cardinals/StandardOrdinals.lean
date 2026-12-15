/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.AlexandroffPlank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal functions on ordinal products

Finite intersections of cylinders bound the weight of powers. In the
planks an open projection onto the closed ordinal interval transfers
its uncountable π-character. The Alexandroff plank changes the topology
at the corner, where countable subsets of the dense columns still have
bounded ordinal projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology OnePoint

namespace TopologyByExample.Cardinals.Standard

/-- A power has weight at most the maximum of the original weight and the index size. -/
theorem weight_power_le {I X : Type} [TopologicalSpace X] {κ : Cardinal}
    (hi : #I ≤ κ) (hw : weight X ≤ κ) : weight (I → X) ≤ κ := by
  classical
  have hκ := (aleph0_le_weight X).trans hw
  obtain ⟨B, hb, hs⟩ := (weight_le_iff hκ).mp hw
  let C (p : I × B) := {f : I → X | f p.1 ∈ p.2.val}
  let A (F : Finset (I × B)) := ⋂ p ∈ F, C p
  rw [weight_le_iff hκ]
  refine ⟨range A, ?_, mk_range_le.trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le hκ ?_)))⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_
      (isTopologicalBasis_pi (X := fun _ : I ↦ X) fun _ ↦ hb) ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_biInter_finset fun p _ ↦ (hb.isOpen p.2.property).preimage
        (continuous_apply p.1)
    · rintro _ ⟨U, F, hu, rfl⟩
      let g (i : F) : I × B := (i.val, ⟨U i.val, hu _ i.property⟩)
      refine ⟨Finset.univ.image g, ?_⟩
      ext f
      simp only [A, C, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
        forall_exists_index, forall_apply_eq_imp_iff, Set.mem_ofPred_eq, g, mem_pi]
      exact Subtype.forall
  · simp only [mk_prod, lift_id]
    exact (mul_le_mul' hi hs).trans_eq (mul_eq_self hκ)

/-- The first-countable space of countable ordinals has weight at most ℵ₁. -/
theorem weight_omegaOne : weight OmegaOne ≤ ℵ₁ :=
  (weight_le_max_card_character _).trans
    (max_le ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_omegaOne.le)
      ((character_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))

/-- Countable powers preserve the upper bound ℵ₁ on weight. -/
theorem weight_omegaOnePower : weight (ℕ → OmegaOne) ≤ ℵ₁ :=
  weight_power_le (mk_nat.trans_le aleph0_lt_aleph_one.le) weight_omegaOne

/-- Adjoining the last point preserves the weight bound. -/
theorem weight_omegaOnePlusOne : weight (OnePoint OmegaOne) ≤ ℵ₁ :=
  (weight_onePoint_le _).trans weight_omegaOne

/-- Every countable set of countable ordinals lies in a compact initial segment. -/
theorem piCharacter_omegaOnePlusOne : ℵ₁ ≤ piCharacter (OnePoint OmegaOne) := by
  apply aleph_one_le_piCharacter_onePoint
  intro S hs
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hs
  exact ⟨Iic b, isClosed_Iic, OmegaOne.isCompact_Iic b, fun _ h ↦ hb h⟩

/-- Product weight for the ordinal by its successor. -/
theorem weight_omegaOne_times_successor : weight (OmegaOne × OnePoint OmegaOne) ≤ ℵ₁ := by
  rw [weight_prod]
  exact max_le weight_omegaOne weight_omegaOnePlusOne

/-- Project onto the closed ordinal. -/
theorem piCharacter_omegaOne_times_successor : ℵ₁ ≤ piCharacter (OmegaOne × OnePoint OmegaOne) :=
  piCharacter_omegaOnePlusOne.trans
    (piCharacter_le_of_isOpenMap isOpenMap_snd continuous_snd Prod.snd_surjective)

/-- The second coordinate of the Tychonoff plank is homeomorphic to compactified ℕ. -/
theorem weight_tychonoffPlank :
    weight (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ ℵ₁ := by
  have hw : weight (OnePoint OmegaOne × OnePoint ℕ) ≤ ℵ₁ := by
    rw [weight_prod, weight_onePoint ℕ]
    exact max_le weight_omegaOnePlusOne
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨_, TychonoffPlank.onePointHomeomorph.symm.isInducing.isTopologicalBasis hb, ?_⟩
  have h := (mk_image_le_lift (s := B)
    (f := preimage TychonoffPlank.onePointHomeomorph.symm)).trans (lift_le.mpr hs)
  simpa using h

/-- Open continuous surjections transfer uncountable π-character across universes. -/
theorem aleph_one_le_piCharacter_of_isOpenMap {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) (hp : ℵ₁ ≤ piCharacter Y) : ℵ₁ ≤ piCharacter X := by
  rw [aleph_one_le_iff] at hp ⊢
  by_contra! h
  refine hp.not_ge ((piCharacter_le_iff le_rfl).mpr ?_)
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨B, ⟨hb, hr⟩, hsB⟩ := (piCharacter_le_iff le_rfl).mp h x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, le_aleph0_iff_set_countable.mpr
    ((le_aleph0_iff_set_countable.mp hsB).image _)⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · intro V hV hx
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- The first projection of the plank is an open surjection. -/
theorem piCharacter_tychonoffPlank :
    ℵ₁ ≤ piCharacter (OnePoint OmegaOne × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) :=
  aleph_one_le_piCharacter_of_isOpenMap isOpenMap_fst continuous_fst
    (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩) piCharacter_omegaOnePlusOne

/-- Passing to the deleted plank does not increase weight. -/
theorem weight_deletedTychonoffPlank : weight DeletedTychonoffPlank ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le weight_omegaOnePlusOne
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

/-- The first projection of the deleted plank remains an open surjection. -/
theorem piCharacter_deletedTychonoffPlank : ℵ₁ ≤ piCharacter DeletedTychonoffPlank :=
  piCharacter_omegaOnePlusOne.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedTychonoffPlank.mkNat x 0, rfl⟩))

/-- The deleted ordinal square embeds in the product of two compactified ordinals. -/
theorem weight_deletedOrdinalSquare : weight DeletedOrdinalSquare ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, max_self, ← weight_homeomorph OmegaOnePlusOne.homeomorphWithTop]
  exact weight_omegaOnePlusOne

/-- The deleted ordinal square has an open projection onto the whole closed ordinal. -/
theorem piCharacter_deletedOrdinalSquare : ℵ₁ ≤ piCharacter DeletedOrdinalSquare := by
  have h := piCharacter_omegaOnePlusOne
  rw [piCharacter_homeomorph OmegaOnePlusOne.homeomorphWithTop] at h
  exact h.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedOrdinalSquare.right x ⊥, rfl⟩))

open AlexandroffPlank

/-- Only the neighbourhoods of the corner require extra base elements. -/
theorem weight_alexandroffPlank : weight AlexandroffPlank ≤ ℵ₁ := by
  have hw : weight Base ≤ ℵ₁ := by
    let : Nonempty (Icc (-1 : ℝ) 1) := ⟨one⟩
    change weight (OnePoint OmegaOne × Icc (-1 : ℝ) 1) ≤ ℵ₁
    rw [weight_prod]
    exact max_le weight_omegaOnePlusOne
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let A := fun p : OmegaOne × ℕ ↦ ofP '' U p.1 p.2
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(preimage toP '' B) ∪ range A, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans ?_)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨b, h, rfl⟩ | ⟨p, rfl⟩)
      · exact (hb.isOpen h).preimage continuous_toP
      · exact isOpen_U p.1 p.2
    intro x W hx ho
    by_cases he : toP x = corner
    · obtain ⟨α, n, h⟩ := ((AlexandroffPlank.isOpen_iff.mp ho) _ hx).2 he
      exact ⟨A (α, n), Or.inr (mem_range_self _),
        ⟨corner, mem_insert _ _, by rw [← he, ofP_toP]⟩, image_subset_iff.mpr h⟩
    obtain ⟨b, h, hxb, hsub⟩ := hb.mem_nhds_iff.mp
      (((AlexandroffPlank.isOpen_iff.mp ho) _ hx).1 he)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), hxb, hsub⟩
  · simp only [mk_prod, mk_nat, mk_omegaOne, lift_id]
    exact (mul_le_mul' le_rfl aleph0_lt_aleph_one.le).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)

/-- Countably many points from the dense columns have bounded ordinal coordinates. -/
theorem piCharacter_alexandroffPlank : ℵ₁ ≤ piCharacter AlexandroffPlank := by
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image
    (f := fun p : OmegaOne × Icc (-1 : ℝ) 1 ↦ col p.1 p.2)
    dense_range_col (ofP corner)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image Prod.fst)
  obtain ⟨_, ⟨p, hp, he⟩, s, hS, rfl⟩ := mem_closure_iff.mp hx _ (isOpen_U b 0)
    (mem_image_of_mem _ (mem_insert _ _))
  have h : p.1 = (s.1 : OnePoint OmegaOne) := congrArg (fun x ↦ (toP x).1) he
  rcases hp with rfl | hp
  · exact coe_ne_infty _ h.symm
  exact hp.1 ⟨s.1, hb (mem_image_of_mem _ hS), h.symm⟩

/-- A row away from the corner retains the ordinal limit and its uncountable pseudocharacter. -/
theorem pseudocharacter_alexandroffPlank : ℵ₁ ≤ pseudocharacter AlexandroffPlank := by
  let := T2Space.of_injective_continuous (f := toP)
    (fun _ _ h ↦ congrArg ofP h) continuous_toP
  apply aleph_one_le_pseudocharacter (fun α ↦ row one α) (row one ∞)
    (fun α h ↦ coe_ne_infty α (congrArg (fun x ↦ (toP x).1) h))
  intro W ho hx
  have hc : one ≠ zero := fun h ↦ one_ne_zero (congrArg Subtype.val h)
  obtain ⟨b, hb⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
    ((ho.preimage (continuous_row hc)).mem_nhds hx)
  exact ⟨Order.succ b, fun β hβ ↦ hb _ ((Order.lt_succ b).trans_le hβ)⟩

assert_standard_axioms weight_omegaOnePower
assert_standard_axioms weight_alexandroffPlank
assert_standard_axioms piCharacter_alexandroffPlank
assert_standard_axioms pseudocharacter_alexandroffPlank

end TopologyByExample.Cardinals.Standard
