/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactVanishing
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Vanishing of singular homology along a well-ordered open cover

At each step Mayer–Vietoris uses homology of the overlap one degree
lower. Compact support puts every class at a limit stage in the
image of an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

variable {X : Type} [TopologicalSpace X] {R : Type} [CommRing R] {n : ℕ}

private def cut {S T : Set X} (h : S ⊆ T) : (Subtype.val ⁻¹' S : Set T) ≃ₜ S where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

private theorem cut_vanish {S T : Set X} (h : S ⊆ T)
    (hs : Subsingleton (SingularHomology R S n)) :
    Subsingleton (SingularHomology R (Subtype.val ⁻¹' S : Set T) n) :=
  (Homeomorph.singularHomologyEquiv R (cut h) n).injective.subsingleton

private theorem mv {U V : Set X} (ho : IsOpen U) (hp : IsOpen V)
    (hc : U ∪ V = Set.univ)
    (hu : Subsingleton (SingularHomology R U (n + 1)))
    (hv : Subsingleton (SingularHomology R V (n + 1)))
    (hi : Subsingleton (SingularHomology R (U ∩ V : Set X) n)) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  refine subsingleton_of_forall_eq 0 fun z ↦ ?_
  have h : mayerVietorisBoundary R ho hp hc n z = 0 := hi.elim _ _
  obtain ⟨a, he⟩ := (mayerVietoris_exact_right R ho hp hc n z).mp h
  have ha : a = 0 := Subsingleton.elim a 0
  rw [ha, map_zero] at he
  exact he.symm

/-- A Mayer–Vietoris step inside a possibly proper subspace. -/
theorem vanish_union {U V : Set X} (ho : IsOpen U) (hp : IsOpen V)
    (hu : Subsingleton (SingularHomology R U (n + 1)))
    (hv : Subsingleton (SingularHomology R V (n + 1)))
    (hi : Subsingleton (SingularHomology R (U ∩ V : Set X) n)) :
    Subsingleton (SingularHomology R (U ∪ V : Set X) (n + 1)) := by
  let S := U ∪ V
  let A : Set S := Subtype.val ⁻¹' U
  let B : Set S := Subtype.val ⁻¹' V
  have ha : IsOpen A := ho.preimage continuous_subtypeVal
  have hb : IsOpen B := hp.preimage continuous_subtypeVal
  have hab : A ∪ B = Set.univ := eq_univ_of_forall fun x ↦ x.property
  refine mv (R := R) (n := n) ha hb hab ?_ ?_ ?_
  · exact cut_vanish (show U ⊆ S from subset_union_left) hu
  · exact cut_vanish (show V ⊆ S from subset_union_right) hv
  rw [show A ∩ B = Subtype.val ⁻¹' (U ∩ V) from (preimage_inter).symm]
  exact cut_vanish (show U ∩ V ⊆ S from inter_subset_left.trans subset_union_left) hi

/-- Compact subsets of an increasing open union lie in individual
members, unless the family is empty. -/
theorem vanish_chain {J : Type} [LinearOrder J] (U : J → Set X) (ho : ∀ j, IsOpen (U j))
    (hm : Monotone U) (h : ∀ j, Subsingleton (SingularHomology R (U j) (n + 1))) :
    Subsingleton (SingularHomology R (⋃ j, U j : Set X) (n + 1)) := by
  refine CompactVanishing.vanish R n ?_
  intro K hK
  rcases K.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact ⟨∅, he.subset, isEmpty_singularHomology_subsingleton R _⟩
  have hc : Subtype.val '' K ⊆ ⋃ j, U j := image_subset_iff.mpr fun y _ ↦ y.property
  obtain ⟨T, hT⟩ := (hK.image continuous_subtypeVal).elim_finite_subcover U ho hc
  obtain ⟨j, hj, -⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem Subtype.val hx))
  let i := T.max' ⟨j, hj⟩
  refine ⟨Subtype.val ⁻¹' U i, ?_, cut_vanish (subset_iUnion U i) (h i)⟩
  intro y hy
  obtain ⟨l, hl, h⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem Subtype.val hy))
  exact hm (Finset.le_max' T l hl) h

/-- Vanishing along a well-ordered cover. The intersections with
earlier unions are tested one homological degree lower. -/
theorem vanish_cover {J : Type} [LinearOrder J] [WellFoundedLT J] (U : J → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hu : ∀ i, Subsingleton (SingularHomology R (U i) (n + 1)))
    (hi : ∀ i, Subsingleton (SingularHomology R (U i ∩ (⋃ j < i, U j) : Set X) n)) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  let V (i : J) := ⋃ j ≤ i, U j
  have hV (i : J) : IsOpen (V i) :=
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j
  have hm : Monotone V := fun _ _ h _ hx ↦ by
    obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨j, hj.trans h, he⟩
  have hv (i : J) : Subsingleton (SingularHomology R (V i) (n + 1)) := by
    induction i using (wellFounded_lt (α := J)).induction with
    | h i ih =>
      let W := ⋃ j < i, U j
      have he : W = ⋃ a : Iio i, V a.val := by
        refine Subset.antisymm ?_ ?_
        · intro x hx
          obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hx
          exact mem_iUnion.mpr ⟨⟨j, hj⟩, mem_iUnion₂.mpr ⟨j, le_rfl, h⟩⟩
        intro x hx
        obtain ⟨a, ha⟩ := mem_iUnion.mp hx
        obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp ha
        exact mem_iUnion₂.mpr ⟨j, hj.trans_lt a.property, h⟩
      have hw : Subsingleton (SingularHomology R W (n + 1)) := by
        rw [he]
        exact vanish_chain (fun a : Iio i ↦ V a.val) (fun a ↦ hV a.val)
          (fun _ _ h ↦ hm h) (fun a ↦ ih _ a.property)
      have eq : V i = U i ∪ W := by
        refine Subset.antisymm ?_ ?_
        · intro x hx
          obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hx
          rcases hj.eq_or_lt with rfl | h'
          · exact Or.inl h
          exact Or.inr (mem_iUnion₂.mpr ⟨j, h', h⟩)
        rintro x (hx | hx)
        · exact mem_iUnion₂.mpr ⟨i, le_rfl, hx⟩
        obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hx
        exact mem_iUnion₂.mpr ⟨j, hj.le, h⟩
      rw [eq]
      exact vanish_union (ho i) (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j)
        (hu i) hw (hi i)
  have he : ⋃ i, V i = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩⟩
  have := vanish_chain V hV hm hv
  rw [he] at this
  exact (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X)
    (n + 1)).symm.injective.subsingleton

end TopologyByExample.ChartLoops
