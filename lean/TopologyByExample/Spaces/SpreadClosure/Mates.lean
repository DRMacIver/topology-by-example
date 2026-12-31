/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Selection

/-!
# Distinct representatives avoiding prescribed images

Given full-sized target sets and a different permutation at
each index, select one representative in each target. Keep
representatives and their mates disjoint across distinct indices
and avoid a fixed smaller set throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {I X : Type} [Infinite X]

/-- A family of two-point choices with no overlaps between indices.
The permutation at each index may fix its representative. -/
theorem paired_representatives (hi : #I ≤ #X) (A : I → Set X) (ha : ∀ i, #X ≤ #(A i))
    (f : I → Equiv.Perm X) {S : Set X} (hs : #S < #X) :
    ∃ z : I → X, (∀ i, z i ∈ A i ∧ f i (z i) ∉ S) ∧ Injective z ∧
      ∀ i j, z i = f j (z j) → i = j := by
  have hk := aleph0_le_mk X
  have hj : #I ≤ #(NovakRecursion.Index #X) := hi.trans_eq (mk_ord_toType #X).symm
  let j := hj.some
  let r := InvImage (· < ·) j
  have hw : WellFounded r := InvImage.wf j wellFounded_lt
  have aux (a : I) (old : ∀ b, r b a → X) :
      ∃ x ∈ A a, f a x ∉ S ∧ ∀ b (hb : r b a),
        x ≠ old b hb ∧ x ≠ f b (old b hb) ∧ f a x ≠ old b hb := by
    let J := {b // r b a}
    have hm : #J < #X := by
      let e (b : J) : Iio (j a) := ⟨j b,b.property⟩
      exact (mk_le_of_injective (f := e) fun _ _ h ↦
        Subtype.ext (j.injective (congrArg Subtype.val h))).trans_lt
          (NovakRecursion.cardinal_initial #X (j a))
    let M := S ∪ range (fun b : J ↦ old b b.property) ∪
      range (fun b : J ↦ f b (old b b.property))
    have hM : #M < #X := (mk_union_le _ _).trans_lt (add_lt_of_lt hk
      ((mk_union_le _ _).trans_lt (add_lt_of_lt hk hs (mk_range_le.trans_lt hm)))
      (mk_range_le.trans_lt hm))
    have he : #(M ∪ (f a).symm '' M : Set X) < #X :=
      (mk_union_le _ _).trans_lt (add_lt_of_lt hk hM (mk_image_le.trans_lt hM))
    obtain ⟨x,hx,hn⟩ := not_subset.mp (show ¬ A a ⊆ M ∪ (f a).symm '' M from
      fun h ↦ he.not_ge ((ha a).trans (mk_le_mk_of_subset h)))
    have h₁ : x ∉ M := fun h ↦ hn (Or.inl h)
    have h₂ : f a x ∉ M := fun h ↦ hn (Or.inr ⟨_,h,(f a).symm_apply_apply x⟩)
    exact ⟨x,hx,fun h ↦ h₂ (Or.inl (Or.inl h)),fun b hb ↦
      ⟨fun e ↦ h₁ (Or.inl (Or.inr ⟨⟨b,hb⟩,e.symm⟩)),
       fun e ↦ h₁ (Or.inr ⟨⟨b,hb⟩,e.symm⟩),
       fun e ↦ h₂ (Or.inl (Or.inr ⟨⟨b,hb⟩,e.symm⟩))⟩⟩
  let z := hw.fix (C := fun _ ↦ X) fun a old ↦ (aux a old).choose
  have step (a : I) : z a ∈ A a ∧ f a (z a) ∉ S ∧
      ∀ b, r b a → z a ≠ z b ∧ z a ≠ f b (z b) ∧ f a (z a) ≠ z b := by
    have he : z a = (aux a (fun b _ ↦ z b)).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (aux a _).choose_spec
  refine ⟨z,fun i ↦ ⟨(step i).1,(step i).2.1⟩,?_,?_⟩
  · intro a b h
    rcases lt_trichotomy (j a) (j b) with t | t | t
    · exact ((step b).2.2 a t).1 h.symm |>.elim
    · exact j.injective t
    · exact ((step a).2.2 b t).1 h |>.elim
  intro a b h
  rcases lt_trichotomy (j a) (j b) with t | t | t
  · exact ((step b).2.2 a t).2.2 h.symm |>.elim
  · exact j.injective t
  · exact ((step a).2.2 b t).2.1 h |>.elim

end TopologyByExample.SpreadClosure
