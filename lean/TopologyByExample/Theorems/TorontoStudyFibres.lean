/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.Tactic.TypeStar

/-!
# Large subfamilies in covers at singular cardinals

A cover by fewer, smaller sets witnesses singularity. An irredundance
condition determines the number of sets. These facts do not require
disjointness of the sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample

universe u

namespace TorontoStudy

variable {X I : Type u} [Infinite X]

/-- A union of fewer than the cofinality many small sets is small. -/
public theorem small_union (B : I → Set X) (hi : #I < (#X).ord.cof)
    (hb : ∀ i, #(B i) < #X) : #(⋃ i, B i) < #X :=
  (mk_iUnion_le B).trans_lt (mul_lt_of_lt (aleph0_le_mk X)
    (hi.trans_le (Ordinal.cof_ord_le _)) (iSup_lt_of_lt_cof_ord hi hb))

/-- A cover by fewer than the cardinality many sets cannot have a
uniform bound below that cardinality on the sizes of its members. -/
public theorem large_piece (B : I → Set X) (hi : #I < #X)
    (hb : #X ≤ #(⋃ i, B i)) {μ : Cardinal.{u}} (hm : μ < #X) :
    ∃ i, μ ≤ #(B i) := by
  by_contra! h
  exact hb.not_gt ((mk_iUnion_le B).trans_lt
    (mul_lt_of_lt (aleph0_le_mk X) hi ((ciSup_le' fun i ↦ (h i).le).trans_lt hm)))

/-- If a full-sized union of small sets takes fewer than `#X` members
and cannot be achieved by fewer indices, the number of indices is
the cofinality of `#X`. -/
public theorem mk_eq_cof_of_cover (B : I → Set X) (hi : #I < #X)
    (hb : #X ≤ #(⋃ i, B i)) (hs : ∀ i, #(B i) < #X)
    (hmin : ∀ s : Set I, #X ≤ #(⋃ i : s, B i.val) → #I ≤ #s) :
    #I = (#X).ord.cof := by
  have hlo : (#X).ord.cof ≤ #I := le_of_not_gt fun h ↦ hb.not_gt (small_union B h hs)
  apply le_antisymm _ hlo
  let J := (#X).ord.ToType
  have hj : #J = #X := mk_ord_toType _
  obtain ⟨C, hc, hC⟩ := Order.exists_cof_eq J
  rw [Ordinal.cof_toType] at hC
  have hseg (a : C) : #(Iic a.val) < #X := by
    exact (mk_Iic_lt a.val (by rw [hj, Ordinal.type_toType])
      ((aleph0_le_mk X).trans_eq hj.symm)).trans_eq hj
  choose f hf using fun a : C ↦ large_piece B hi hb (hseg a)
  let D : Set X := ⋃ i : range f, B i.val
  have hd : #X ≤ #D := by
    by_contra! h
    have hcov : (⋃ a : C, Iic a.val) = (univ : Set J) := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨y, hy, hxy⟩ := hc x
      exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩
    have hbound : (⨆ a : C, #(Iic a.val)) ≤ #D := by
      refine ciSup_le' fun a ↦ (hf a).trans (mk_le_mk_of_subset ?_)
      exact subset_iUnion (fun i : range f ↦ B i.val) ⟨f a, mem_range_self a⟩
    have hlt := (mk_iUnion_le fun a : C ↦ Iic a.val).trans_lt
      (mul_lt_of_lt (aleph0_le_mk X) (hC.trans_lt (hlo.trans_lt hi)) (hbound.trans_lt h))
    rw [hcov, mk_univ, hj] at hlt
    exact lt_irrefl _ hlt
  exact (hmin (range f) hd).trans (mk_range_le.trans_eq hC)

/-- Distinct representatives for a family in which each set is at
least as large as the family. -/
public theorem distinct_choices {Y : Type u} (F : I → Set Y) (hF : ∀ i, #I ≤ #(F i)) :
    ∃ f : I → Y, Function.Injective f ∧ ∀ i, f i ∈ F i := by
  let J := (#I).ord.ToType
  let e : J ≃ I := Classical.choice (Cardinal.eq.mp (mk_ord_toType _))
  have fresh (a : J) (g : ∀ b : J, b < a → Y) :
      ∃ y ∈ F (e a), ∀ b : J, ∀ hb : b < a, y ≠ g b hb := by
    let v : Iio a → Y := fun b ↦ g b.val b.property
    have hn : ¬ F (e a) ⊆ range v := by
      intro h
      have hlt : #(Iio a) < #J := mk_Iio_lt a (by rw [mk_ord_toType, Ordinal.type_toType])
      exact hlt.not_ge (((mk_ord_toType _).le.trans (hF _)).trans
        ((mk_le_mk_of_subset h).trans mk_range_le))
    obtain ⟨y, hy, hn⟩ := not_subset.mp hn
    exact ⟨y, hy, fun b hb he ↦ hn ⟨⟨b, hb⟩, he.symm⟩⟩
  let pick := fun a g ↦ (fresh a g).choose
  let v : J → Y := wellFounded_lt.fix pick
  have hv (a : J) : v a ∈ F (e a) ∧ ∀ b : J, b < a → v a ≠ v b := by
    have eq : v a = pick a (fun b _ ↦ v b) := wellFounded_lt.fix_eq pick a
    have spec := (fresh a fun b _ ↦ v b).choose_spec
    exact ⟨eq.symm ▸ spec.1, fun b hb ↦ eq.symm ▸ spec.2 b hb⟩
  have hinj : Function.Injective v := by
    intro a b h
    rcases lt_trichotomy a b with hlt | he | hlt
    · exact ((hv b).2 a hlt h.symm).elim
    · exact he
    · exact ((hv a).2 b hlt h).elim
  refine ⟨v ∘ e.symm, hinj.comp e.symm.injective, fun i ↦ ?_⟩
  simpa only [Function.comp_apply, e.apply_symm_apply] using (hv (e.symm i)).1

end TorontoStudy
end TopologyByExample
