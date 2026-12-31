/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.AlphaCofinality
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Closing a cardinal under cofinal families of countable subsets

If each set of size less than 𝔟 has a cofinal family of countable subsets of size
less than 𝔟, the fixed points of this cofinality operation are unbounded below 𝔟
when 𝔟 is greater than ℵ₁. Start with a prescribed set and enlarge it at each stage
to have room to index a cofinal family for the union of the earlier sets. After ω₁
steps every countable subset of the union is already covered at some stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha

open Cardinal Set CardinalCharacteristics

private abbrev SmallPart := {S : Set BoundingIndex // #S < boundingNumber}

private theorem extend (A : SmallPart) (κ : Cardinal.{0}) (hk : κ < boundingNumber) :
    ∃ C : SmallPart, A.val ⊆ C.val ∧ κ ≤ #C.val := by
  have hle : #κ.ord.ToType ≤ #BoundingIndex := by
    rw [mk_ord_toType, cardinal_boundingIndex]
    exact hk.le
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ↪ BoundingIndex) := hle
  have he : #(range e) = κ := (mk_range_eq _ e.injective).trans (mk_ord_toType _)
  have hu : #(A.val ∪ range e : Set BoundingIndex) < boundingNumber :=
    (mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_lt_boundingNumber.le A.property (he.trans_lt hk))
  exact ⟨⟨_, hu⟩, subset_union_left, he.ge.trans (mk_le_mk_of_subset subset_union_right)⟩

private theorem countable_bounded {T : Type} (A : OmegaOne → Set T)
    {D : Set T} (hd : D.Countable) (hs : D ⊆ ⋃ i, A i) :
    ∃ j, D ⊆ ⋃ i : Iio j, A i.val := by
  have h (x : D) : ∃ i, x.val ∈ A i := mem_iUnion.mp (hs x.property)
  choose f hf using h
  have : Countable D := hd.to_subtype
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  refine ⟨Order.succ j, fun x hx ↦ ?_⟩
  have hj' : f ⟨x, hx⟩ < Order.succ j := (hj (mem_range_self _)).trans_lt (Order.lt_succ _)
  exact mem_iUnion.mpr ⟨⟨_, hj'⟩, hf ⟨x, hx⟩⟩

/-- Close a set of size at least ℵ₁ and less than 𝔟 under the size of a cofinal family
of countable subsets, staying below 𝔟. -/
theorem exists_cofinal_closure {κ : Cardinal.{0}} (hk : ℵ₁ ≤ κ) (hlt : κ < boundingNumber)
    (hc : ∀ S : Set BoundingIndex, #S < boundingNumber →
      ∃ F, CoversCountable S F ∧ #F < boundingNumber) :
    ∃ (X : Type) (F : Set (Set X)), κ ≤ #X ∧ #X < boundingNumber ∧
      (∀ D ∈ F, D.Countable) ∧ (∀ D : Set X, D.Countable → ∃ E ∈ F, D ⊆ E) ∧ #F ≤ #X := by
  classical
  have hω : #OmegaOne ≤ κ := OrdinalCardinalities.omegaOne.trans_le hk
  have hω' := hω.trans_lt hlt
  let empty : SmallPart := ⟨∅, by simpa using aleph0_lt_boundingNumber.pos⟩
  obtain ⟨A, -, hA⟩ := extend empty κ hlt
  choose F hF hsize using fun S : SmallPart ↦ hc S.val S.property
  choose step hstep hcard using fun S ↦ extend A #(F S) (hsize S)
  let prior (i : OmegaOne) (g : Iio i → SmallPart) : SmallPart :=
    ⟨⋃ j, (g j).val, (card_iUnion_lt_iff_forall_of_isRegular isRegular_boundingNumber
      ((mk_set_le _).trans_lt hω')).mpr fun j ↦ (g j).property⟩
  let f : OmegaOne → SmallPart := wellFounded_lt.fix fun i g ↦
    step (prior i fun j ↦ g j.val j.property)
  let P (i : OmegaOne) := prior i fun j ↦ f j.val
  have hf (i : OmegaOne) : f i = step (P i) := WellFounded.fix_eq _ _ _
  let T := ⋃ i, (f i).val
  have hsub (i : OmegaOne) : (step (P i)).val ⊆ T := by
    rw [← hf]
    exact subset_iUnion (fun j ↦ (f j).val) i
  have hl : κ ≤ #T := hA.trans (mk_le_mk_of_subset ((hstep (P ⊥)).trans (hsub ⊥)))
  have hu : #T < boundingNumber :=
    (card_iUnion_lt_iff_forall_of_isRegular isRegular_boundingNumber hω').mpr
      fun i ↦ (f i).property
  let G := ⋃ i, F (P i)
  refine ⟨T, (fun C ↦ (Subtype.val : T → BoundingIndex) ⁻¹' C) '' G, hl, hu,
    ?_, fun D hd ↦ ?_, mk_image_le.trans ?_⟩
  · rintro _ ⟨C, hC, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hC
    exact ((hF (P i) |>.1 C hi).2).preimage Subtype.val_injective
  · obtain ⟨i, hi⟩ := countable_bounded (fun i ↦ (f i).val) (hd.image Subtype.val)
      (by rintro _ ⟨x, -, rfl⟩; exact x.property)
    obtain ⟨C, hC, hDC⟩ := (hF (P i)).2 _ hi (hd.image Subtype.val)
    exact ⟨_, ⟨C, mem_iUnion.mpr ⟨i, hC⟩, rfl⟩, fun x hx ↦ hDC (mem_image_of_mem _ hx)⟩
  refine (mk_iUnion_le _).trans (mul_le_of_le (aleph0_le_aleph _ |>.trans (hk.trans hl))
    (hω.trans hl) (ciSup_le' fun i ↦ ?_))
  exact (hcard (P i)).trans (mk_le_mk_of_subset (hsub i))

end TopologyByExample.Alpha
