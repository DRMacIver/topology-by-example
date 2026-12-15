/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneBeta
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinalities of ultrafilter bases

A uniform ultrafilter on an infinite set requires strictly more basic
sets than there are points. Given a proposed small basis, recursively
choose two fresh witnesses from each of its members. Both collections
of witnesses must belong to the ultrafilter, contradicting disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X : Type} (p : Ultrafilter X)

/-- The least size of an inclusion basis for an ultrafilter. -/
def ultraCharacter : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
    (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ}

theorem ultraCharacter_le_iff {κ : Cardinal.{0}} :
    ultraCharacter p ≤ κ ↔ ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
      (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B ≤ κ := by
  constructor
  · intro h
    have he : ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = ultraCharacter p :=
      csInf_mem (s := {κ | ∃ B : Set (Set X), (∀ b ∈ B, b ∈ p) ∧
        (∀ A ∈ p, ∃ b ∈ B, b ⊆ A) ∧ #B = κ})
        ⟨_, {A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩, rfl⟩
    obtain ⟨B, hb, hs, heq⟩ := he
    exact ⟨B, hb, hs, heq.trans_le h⟩
  · rintro ⟨B, hb, hs, h⟩
    exact le_trans (b := #B) (csInf_le' ⟨B, hb, hs, rfl⟩) h

/-- The full filter gives a basis. -/
theorem ultraCharacter_le : ultraCharacter p ≤ 2 ^ #X := by
  rw [ultraCharacter_le_iff]
  exact ⟨{A | A ∈ p}, fun _ h ↦ h, fun A h ↦ ⟨A, h, Subset.rfl⟩,
    (mk_set_le _).trans_eq mk_set⟩

private theorem exists_representatives {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (A : I → Set X) (ha : ∀ i, #I ≤ #(A i)) :
    ∃ f : I → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  have he (i : I) (g : ∀ j, j < i → X) : ∃ x ∈ A i, ∀ j, ∀ h : j < i, x ≠ g j h := by
    by_contra! h
    have hs : A i ⊆ range (fun j : Iio i ↦ g j j.property) := by
      intro x hx
      obtain ⟨j, hj, he⟩ := h x hx
      exact ⟨⟨j, hj⟩, he.symm⟩
    exact (mk_Iio_lt i hi).not_ge ((ha i).trans ((mk_le_mk_of_subset hs).trans mk_range_le))
  let f : I → X := WellFounded.fix (wellFounded_lt (α := I))
    fun i rec ↦ (he i rec).choose
  have hf (i : I) : f i ∈ A i ∧ ∀ j, j < i → f i ≠ f j := by
    have h : f i = (he i fun j _ ↦ f j).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [h]
    exact (he i fun j _ ↦ f j).choose_spec
  refine ⟨f, ?_, fun i ↦ (hf i).1⟩
  intro i j h
  exact le_antisymm (le_of_not_gt fun hlt ↦ (hf i).2 j hlt h)
    (le_of_not_gt fun hlt ↦ (hf j).2 i hlt h.symm)

/-- A uniform ultrafilter on an infinite set has no basis as small as the set. -/
theorem mk_lt_ultraCharacter [Infinite X] (hp : ∀ A ∈ p, #X ≤ #A) :
    #X < ultraCharacter p := by
  classical
  by_contra! h
  obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff p).mp h
  obtain ⟨b, hB, -⟩ := hs _ Filter.univ_mem
  have : Nonempty B := ⟨⟨b, hB⟩⟩
  let I := (Cardinal.mk X).ord.ToType
  have hi : #I = #X := mk_ord_toType _
  have hle : #(B × Bool) ≤ #I := by
    rw [hi, mk_prod, lift_id, lift_id, mk_bool]
    have hx := aleph0_le_mk X
    have htwo : (2 : Cardinal.{0}) < ℵ₀ := by simp
    exact (mul_le_mul' hc (htwo.le.trans hx)).trans_eq (mul_eq_self hx)
  obtain ⟨e⟩ : Nonempty (B × Bool ↪ I) := hle
  let g := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  obtain ⟨f, hf, hm⟩ := exists_representatives (I := I) (by simp [I])
    (fun i ↦ (g i).1.val) (fun i ↦ hi.trans_le (hp _ (hb _ (g i).1.property)))
  let A (c : Bool) := f '' {i | (g i).2 = c}
  have ha (c : Bool) : A c ∈ p := by
    by_contra hn
    obtain ⟨b, hB, hsub⟩ := hs _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
    obtain ⟨i, hi⟩ := hg (⟨b, hB⟩, c)
    have hm' := hm i
    rw [hi] at hm'
    exact hsub hm' ⟨i, congrArg Prod.snd hi, rfl⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, j, hj, he⟩ := Ultrafilter.nonempty_of_mem
    (Filter.inter_mem (ha false) (ha true))
  obtain rfl := hf he
  exact Bool.false_ne_true (Eq.trans (Eq.symm hi) hj)

assert_standard_axioms mk_lt_ultraCharacter

end TopologyByExample.Cardinals.Standard
