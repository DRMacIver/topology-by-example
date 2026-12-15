/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Right-order tail extensions

Adjoining the tail forces Lindelöf degree ℵ₁. The original copy is open,
and each new point has a least neighbourhood, so local π-bases transfer.
In any subspace, just one point suffices to make a dense set of the old
part dense in the entire subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open RightOrderOmegaOneTail

variable {X : Type} {κ : Cardinal}

/-- Adding the ordinal tail brings a small space up to ℵ₁. -/
theorem mk_tail (h : #X ≤ ℵ₁) : #(RightOrderOmegaOneTail X) = ℵ₁ := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, add_comm, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left h]

/-- In particular this holds for a countable original space. -/
theorem mk_tail_countable [Countable X] : #(RightOrderOmegaOneTail X) = ℵ₁ :=
  mk_tail (mk_le_aleph0.trans aleph0_lt_aleph_one.le)

variable [TopologicalSpace X]

private theorem upTo_subset {U : Set (RightOrderOmegaOneTail X)} {a : OmegaOne}
    (ho : IsOpen U) (ha : inr a ∈ U) : upTo a ⊆ U := by
  rintro (x | b) h
  · exact (specializes_inl_inr x a).mem_open ho ha
  · exact (specializes_inr_inr (show b ≤ a from h)).mem_open ho ha

/-- Selecting one member of a cover at each tail point also covers the entire original copy. -/
theorem lindelofDegree_tail : lindelofDegree (RightOrderOmegaOneTail X) = ℵ₁ := by
  refine le_antisymm ((lindelofDegree_le_iff aleph0_lt_aleph_one.le).mpr ?_) ?_
  · intro U ho hu
    have hex (a : OmegaOne) : ∃ V ∈ U, inr a ∈ V :=
      mem_sUnion.mp (show inr a ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv ha using hex
    refine ⟨range V, range_subset_iff.mpr hv, mk_range_le.trans_eq mk_omegaOne,
      eq_univ_of_forall ?_⟩
    rintro (x | a)
    · exact mem_sUnion.mpr ⟨V ⊥, mem_range_self _,
        (specializes_inl_inr x ⊥).mem_open (ho _ (hv ⊥)) (ha ⊥)⟩
    · exact mem_sUnion.mpr ⟨V a, mem_range_self _, ha a⟩
  · rw [aleph_one_le_iff]
    by_contra! h
    exact not_lindelofSpace (X := X)
      (lindelofDegree_eq_aleph0_iff.mp (le_antisymm h (aleph0_le_lindelofDegree _)))

/-- Add the least neighbourhood of each tail point to a base of X. -/
theorem weight_tail_le (h : weight X ≤ κ) (hk : ℵ₁ ≤ κ) :
    weight (RightOrderOmegaOneTail X) ≤ κ := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff (aleph0_lt_aleph_one.le.trans hk)).mp h
  rw [weight_le_iff (aleph0_lt_aleph_one.le.trans hk)]
  refine ⟨(image inl '' B) ∪ range upTo, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans (mk_omegaOne.trans_le hk))).trans_eq
      (add_eq_self (aleph0_lt_aleph_one.le.trans hk)))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact isOpenEmbedding_inl.isOpenMap _ (hb.isOpen h)
    · exact isOpen_upTo a
  rintro (x | a) U hx ho
  · obtain ⟨b, h, hxb, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ inl ⁻¹' U from hx) (ho.preimage RightOrderOmegaOneTail.continuous_inl)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hxb, image_subset_iff.mpr hs⟩
  · exact ⟨_, Or.inr (mem_range_self a), show a ≤ a from le_rfl, upTo_subset ho hx⟩

theorem weight_tail_secondCountable [SecondCountableTopology X] :
    weight (RightOrderOmegaOneTail X) ≤ ℵ₁ :=
  weight_tail_le ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le) le_rfl

/-- Adding a tail does not increase local π-base sizes. -/
theorem piCharacter_tail_le : piCharacter (RightOrderOmegaOneTail X) ≤ piCharacter X := by
  rw [piCharacter_le_iff (aleph0_le_piCharacter X)]
  rintro (x | a)
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter X)).mp le_rfl x
    refine ⟨image inl '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact ⟨isOpenEmbedding_inl.isOpenMap _ (ho b h).1, (ho b h).2.image _⟩
    · intro U hu hx
      obtain ⟨b, h, hs⟩ := hr _ (hu.preimage RightOrderOmegaOneTail.continuous_inl) hx
      exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩
  · refine ⟨{upTo a}, ⟨?_, ?_⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_piCharacter _)⟩
    · rintro _ rfl
      exact ⟨isOpen_upTo _, inr a, show a ≤ a from le_rfl⟩
    · intro U hu hx
      exact ⟨_, mem_singleton _, upTo_subset hu hx⟩

omit [TopologicalSpace X] in
/-- A subspace meeting the tail has a least new point. -/
private theorem least_tail (S : Set (RightOrderOmegaOneTail X)) :
    ∃ T : Set S, T.Subsingleton ∧ ∀ a : OmegaOne, inr a ∈ S →
      ∃ b ≤ a, ∃ hb : inr b ∈ S, (⟨inr b, hb⟩ : S) ∈ T := by
  by_cases h : {a : OmegaOne | inr a ∈ S}.Nonempty
  · obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min _ h
    exact ⟨{⟨inr b, hb⟩}, subsingleton_singleton, fun a ha ↦
      ⟨b, not_lt.mp (hmin a ha), hb, mem_singleton _⟩⟩
  · exact ⟨∅, subsingleton_empty, fun a ha ↦ (h ⟨a, ha⟩).elim⟩

/-- Adjoin at most one tail point to a dense subset of the old part. -/
theorem hereditaryDensity_tail :
    hereditaryDensity (RightOrderOmegaOneTail X) = hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  refine le_antisymm ((hereditaryDensity_le_iff hk).mpr ?_)
    (hereditaryDensity_le_of_isEmbedding isOpenEmbedding_inl.isEmbedding)
  intro S
  let A := inl ⁻¹' S
  let f : A → S := fun a ↦ ⟨inl a.val, a.property⟩
  have hf : Continuous f :=
    (RightOrderOmegaOneTail.continuous_inl.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  obtain ⟨T, ht, hm⟩ := least_tail S
  refine (density_le_iff hk).mpr ⟨f '' D ∪ T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans (hs.trans (density_subspace_le_hereditaryDensity A)))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))⟩
  rintro ⟨x | a, hx⟩
  · exact closure_mono subset_union_left (image_closure_subset_closure_image hf
      (mem_image_of_mem f (hd (⟨x, hx⟩ : A))))
  · obtain ⟨b, hb, hs, ht⟩ := hm a hx
    have h : (⟨inr b, hs⟩ : S) ⤳ ⟨inr a, hx⟩ :=
      (subtype_specializes_iff _ _).mpr (specializes_inr_inr hb)
    exact closure_mono (singleton_subset_iff.mpr (Or.inr ht)) h.mem_closure

theorem hereditaryDensity_tail_secondCountable [SecondCountableTopology X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_weight X).trans_eq
    (weight_eq_aleph0_iff.mpr inferInstance))

theorem hereditaryDensity_tail_countable [Countable X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_networkWeight X).trans
    ((networkWeight_le_card X).trans_eq (card_eq_aleph0_iff.mpr inferInstance)))

assert_standard_axioms lindelofDegree_tail
assert_standard_axioms weight_tail_le
assert_standard_axioms piCharacter_tail_le
assert_standard_axioms hereditaryDensity_tail

end TopologyByExample.Cardinals.Standard
