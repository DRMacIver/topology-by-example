/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.20: the order type of a well-ordered set is a unique ordinal

Let `A` be a set and `R` a well-ordering of its members. The item introduces the order type `o.t.(R)`
as an ordinal set, together with a bijection onto `A` that carries membership between members of the
ordinal to the relation `R` between their images, and says that this ordinal is unique with that
property. The named object is the glossary's `ZFSet.orderType`, so the first statement is about it,
and the second says that the ordinal set with the property is unique. The statements are made on
`ZFSet`, since they concern which set an ordinal is. A well-ordering is Mathlib's `IsWellOrder` on the
members of `A`, as in the glossary.

No hypothesis is added. The empty case is covered by the empty ordinal and the empty bijection.

The existence part is proved by transporting the ordinal `Ordinal.type` of the induced well-order along
the enumeration of its initial segments, and the uniqueness part by a membership-preserving bijection
between two ordinal sets, which forces the two sets to coincide.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.20 helper. Two ordinal sets joined by a map `g` that sends members of `x` into `y`,
is onto `y`, and preserves membership in both directions, are equal. The map fixes every member of
`x`: by induction on the member, its image is the set of earlier members, which are fixed. -/
private theorem eq_of_mem_preserving (x y : ZFSet.{u}) (hx : x.IsOrdinal) (hy : y.IsOrdinal)
    (g : ZFSet.{u} → ZFSet.{u}) (hmaps : ∀ a ∈ x, g a ∈ y) (hsurj : ∀ c ∈ y, ∃ b ∈ x, g b = c)
    (hmem : ∀ a ∈ x, ∀ b ∈ x, a ∈ b ↔ g a ∈ g b) : x = y := by
  have key : ∀ a : ZFSet.{u}, a ∈ x → g a = a := by
    refine fun a => ZFSet.inductionOn (p := fun a => a ∈ x → g a = a) a ?_
    intro a ih ha
    have hxa : a ⊆ x := hx.subset_of_mem ha
    ext c
    constructor
    · intro hc
      have hcy : c ∈ y := hy.subset_of_mem (hmaps a ha) hc
      obtain ⟨b, hb, hbc⟩ := hsurj c hcy
      subst hbc
      have hba : b ∈ a := (hmem b hb a ha).2 hc
      rw [ih b hba (hxa hba)]
      exact hba
    · intro hc
      have hgc : g c = c := ih c hc (hxa hc)
      have h := (hmem c (hxa hc) a ha).1 hc
      rw [hgc] at h
      exact h
  ext c
  constructor
  · intro hc
    have h := hmaps c hc
    rwa [key c hc] at h
  · intro hc
    obtain ⟨b, hb, hbc⟩ := hsurj c hc
    rw [← hbc, key b hb]
    exact hb

/-- Halbeisen 3.20 helper. The order type of a well-ordering `r` on a type `β` that is in bijection
with `A` by `e`, with `r` matching `R` through `e`, is a set in bijection with `A`, with membership
corresponding to `R`. The bijection sends a member `b` of the ordinal to the element of `β` enumerated
at the initial segment below `b`. -/
private theorem exists_iso_type_toZFSet (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) {β : Type u}
    (r : β → β → Prop) [IsWellOrder β r] (e : β ≃ ↥A) (he : ∀ a b : β, r a b ↔ R (e a) (e b)) :
    ∃ w : ↥(Ordinal.type r).toZFSet ≃ ↥A,
      ∀ a b : ↥(Ordinal.type r).toZFSet, a.1 ∈ b.1 ↔ R (w a) (w b) := by
  let F : Set.Iio (Ordinal.type r) → ↥(Ordinal.type r).toZFSet := fun a =>
    ⟨a.1.toZFSet, Ordinal.mem_toZFSet_iff.2 ⟨a.1, a.2, rfl⟩⟩
  have hF : Function.Bijective F := by
    constructor
    · intro a b hab
      apply Subtype.ext
      apply Ordinal.toZFSet_injective
      exact congrArg Subtype.val hab
    · intro x
      obtain ⟨a, ha, hax⟩ := Ordinal.mem_toZFSet_iff.1 x.2
      exact ⟨⟨a, ha⟩, Subtype.ext hax⟩
  refine ⟨(Equiv.ofBijective F hF).symm.trans ((Ordinal.enum r).toEquiv.trans e), ?_⟩
  have hw : ∀ c : Set.Iio (Ordinal.type r),
      ((Equiv.ofBijective F hF).symm.trans ((Ordinal.enum r).toEquiv.trans e)) (F c)
        = e ((Ordinal.enum r) c) := fun c => by
    rw [Equiv.trans_apply, Equiv.ofBijective_symm_apply_apply]
    rfl
  intro p q
  obtain ⟨a, rfl⟩ := hF.2 p
  obtain ⟨b, rfl⟩ := hF.2 q
  rw [hw a, hw b]
  show a.1.toZFSet ∈ b.1.toZFSet ↔ _
  rw [Ordinal.toZFSet_mem_toZFSet_iff, ← he]
  exact ((Ordinal.enum r).map_rel_iff).symm

/-- Halbeisen 3.20. The order type of a well-ordering of a set is an ordinal, and it is in bijection
with the set so that membership corresponds to the well-ordering. -/
theorem orderType_isOrdinal_and_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    (ZFSet.orderType A R).IsOrdinal ∧
      ∃ w : ↥(ZFSet.orderType A R) ≃ ↥A,
        ∀ a b : ↥(ZFSet.orderType A R), a.1 ∈ b.1 ↔ R (w a) (w b) := by
  refine ⟨ZFSet.isOrdinal_orderType A R, ?_⟩
  exact exists_iso_type_toZFSet A R ((equivShrink.{u} ↥A).symm ⁻¹'o R) (equivShrink.{u} ↥A).symm
    (fun _ _ => Iff.rfl)

/-- Halbeisen 3.20 (uniqueness). For a well-ordering of a set, there is exactly one ordinal set that is
in bijection with the set so that membership corresponds to the well-ordering. -/
theorem exists_unique_ordinal_iso (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    ∃! o : ZFSet.{u}, o.IsOrdinal ∧
      ∃ w : ↥o ≃ ↥A, ∀ a b : ↥o, a.1 ∈ b.1 ↔ R (w a) (w b) := by
  classical
  obtain ⟨hO, w, hw⟩ := orderType_isOrdinal_and_iso A R
  refine ⟨ZFSet.orderType A R, ⟨hO, w, hw⟩, ?_⟩
  rintro o' ⟨ho', w', hw'⟩
  refine (eq_of_mem_preserving o' (ZFSet.orderType A R) ho' hO
    (fun a => if h : a ∈ o' then (w.symm (w' ⟨a, h⟩)).1 else a) ?_ ?_ ?_)
  · intro a ha
    simp only [ha, ↓reduceDIte]
    exact (w.symm (w' ⟨a, ha⟩)).2
  · intro c hc
    have hmem : (w'.symm (w ⟨c, hc⟩)).1 ∈ o' := (w'.symm (w ⟨c, hc⟩)).2
    refine ⟨(w'.symm (w ⟨c, hc⟩)).1, hmem, ?_⟩
    simp only [hmem, ↓reduceDIte]
    have h2 : w' ⟨(w'.symm (w ⟨c, hc⟩)).1, hmem⟩ = w ⟨c, hc⟩ := Equiv.apply_symm_apply _ _
    rw [h2, Equiv.symm_apply_apply]
  · intro a ha b hb
    simp only [ha, hb, ↓reduceDIte]
    have h1 := hw (w.symm (w' ⟨a, ha⟩)) (w.symm (w' ⟨b, hb⟩))
    rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at h1
    rw [h1]
    exact hw' ⟨a, ha⟩ ⟨b, hb⟩

end Halbeisen
