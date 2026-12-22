/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitExtensions
import Mathlib.Tactic.TypeStar

/-!
# Recognizing the factors of a product order

Suppose that a connected finite poset has a maximal element with a two-point
principal ideal. If the other factor has a least element and satisfies an
elementary divisibility condition, every order automorphism acts independently
on the two factors. Counting principal ideals and filters recognises one
column. Comparability then determines all the others.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set

/-- There is a maximal element covering a minimal element as its only predecessor. -/
def ShortLeaf (X : Type*) [PartialOrder X] : Prop :=
  ∃ t : X, IsMax t ∧ Nat.card (Iic t) = 2

/-- The size of the principal filter at any atom fails to divide the total size. -/
def FilterDivisibility (Y : Type*) [PartialOrder Y] : Prop :=
  ∀ y : Y, Nat.card (Iic y) = 2 → ¬ Nat.card (Ici y) ∣ Nat.card Y

namespace Columns

variable {X Y : Type*} [PartialOrder X] [PartialOrder Y] [OrderBot Y]
  {e : Equiv.Perm (X × Y)}

/-- On one vertical copy of the second factor, the second projection
of the automorphism agrees with a prescribed permutation. -/
def Matches (e : Equiv.Perm (X × Y)) (g : Equiv.Perm Y) (x : X) : Prop :=
  ∀ y, (e (x, y)).2 = g y

private theorem fst_fixed (he : PreservesOrder e) {g : Equiv.Perm Y} {x : X}
    (hx : Matches e g x) (y : Y) :
    (e (x, y)).1 = (e (x, ⊥)).1 := by
  have h := (he (x, ⊥) (x, y)).mpr ⟨le_rfl, bot_le⟩
  let p := ((e (x, ⊥)).1, (e (x, y)).2)
  obtain ⟨⟨z, t⟩, hp⟩ := e.surjective p
  have h₁ : (x, (⊥ : Y)) ≤ (z, t) := (he _ _).mp (by rw [hp]; exact ⟨le_rfl, h.2⟩)
  have h₂ : (z, t) ≤ (x, y) := (he _ _).mp (by rw [hp]; exact ⟨h.1, le_rfl⟩)
  obtain rfl : x = z := le_antisymm h₁.1 h₂.1
  have heq : g t = g y := (hx t).symm.trans ((congrArg Prod.snd hp).trans (hx y))
  obtain rfl := g.injective heq
  have hp' := congrArg Prod.fst hp
  exact hp'

private theorem comparable (he : PreservesOrder e) {g : Equiv.Perm Y}
    (hg : PreservesOrder g) {x z : X} (h : x ≤ z) : Matches e g x ↔ Matches e g z := by
  constructor
  · intro hx y
    have hh := (he (x, y) (z, y)).mpr ⟨h, le_rfl⟩
    obtain ⟨t, ht⟩ := g.surjective (e (z, y)).2
    have hty : (x, t) ≤ (z, y) :=
      (he _ _).mp ⟨(fst_fixed he hx t).le.trans
        ((fst_fixed he hx y).ge.trans hh.1), (hx t).le.trans ht.le⟩
    exact le_antisymm (ht.ge.trans ((hg _ _).mpr hty.2)) ((hx y).ge.trans hh.2)
  intro hz y
  have hh := (he (x, y) (z, y)).mpr ⟨h, le_rfl⟩
  obtain ⟨t, ht⟩ := g.surjective (e (x, y)).2
  have hyt : (x, y) ≤ (z, t) :=
    (he _ _).mp ⟨hh.1.trans ((fst_fixed he hz y).le.trans
      (fst_fixed he hz t).ge), ht.ge.trans (hz t).ge⟩
  exact le_antisymm (hh.2.trans (hz y).le) (((hg _ _).mpr hyt.2).trans ht.le)

private theorem propagate (he : PreservesOrder e) {g : Equiv.Perm Y}
    (hg : PreservesOrder g) {x z : X} (h : Relation.EqvGen (· ≤ ·) x z) :
    Matches e g x ↔ Matches e g z := by
  induction h with
  | rel _ _ h => exact comparable he hg h
  | refl => exact Iff.rfl
  | symm _ _ _ h => exact h.symm
  | trans _ _ _ _ _ h₁ h₂ => exact h₁.trans h₂

private theorem down (he : PreservesOrder e) (x : X) :
    Nat.card (Iic x) =
      Nat.card (Iic (e (x, ⊥)).1) * Nat.card (Iic (e (x, ⊥)).2) := by
  have h : Nat.card (Iic (x, (⊥ : Y))) = Nat.card (Iic (e (x, ⊥))) :=
    Nat.card_congr (e.subtypeEquiv (p := fun z ↦ z ≤ (x, ⊥))
      (q := fun z ↦ z ≤ e (x, ⊥)) (fun z ↦ (he z _).symm))
  have card (p : X × Y) :
      Nat.card (Iic p) = Nat.card (Iic p.1) * Nat.card (Iic p.2) :=
    (Nat.card_congr (Equiv.Set.prod (Iic p.1) (Iic p.2))).trans (Nat.card_prod _ _)
  rw [card, card] at h
  simpa using h

private theorem up (he : PreservesOrder e) {x : X} (hx : IsMax x) :
    Nat.card Y = Nat.card (Ici (e (x, ⊥)).1) * Nat.card (Ici (e (x, ⊥)).2) := by
  have h : Nat.card (Ici (x, (⊥ : Y))) = Nat.card (Ici (e (x, ⊥))) :=
    Nat.card_congr (e.subtypeEquiv (p := fun z ↦ (x, ⊥) ≤ z)
      (q := fun z ↦ e (x, ⊥) ≤ z) (fun z ↦ (he _ z).symm))
  have card (p : X × Y) :
      Nat.card (Ici p) = Nat.card (Ici p.1) * Nat.card (Ici p.2) :=
    (Nat.card_congr (Equiv.Set.prod (Ici p.1) (Ici p.2))).trans (Nat.card_prod _ _)
  rw [card, card] at h
  simpa [hx.Ici_eq] using h

variable [Finite Y]

private theorem first_column [Finite X] (he : PreservesOrder e) (hy : FilterDivisibility Y)
    {x : X} (hx : IsMax x) (ht : Nat.card (Iic x) = 2) :
    ∃ g : Equiv.Perm Y, PreservesOrder g ∧ Matches e g x := by
  let u := e (x, ⊥)
  have h₁ : u.2 = ⊥ := by
    by_contra hn
    have hd := down he x
    rw [ht] at hd
    have hl : 1 < Nat.card (Iic u.2) := by
      rw [Finite.one_lt_card_iff_nontrivial]
      exact ⟨⟨⟨u.2, le_rfl⟩, ⟨⊥, bot_le⟩, fun h ↦ hn (congrArg Subtype.val h)⟩⟩
    have hh : Nat.card (Iic u.2) ≤ 2 := Nat.le_of_dvd (by decide)
      ⟨_, hd.trans (Nat.mul_comm _ _)⟩
    exact hy _ (show Nat.card (Iic u.2) = 2 by omega)
      ⟨_, (up he hx).trans (Nat.mul_comm _ _)⟩
  have h₂ : Nat.card (Ici u.1) = 1 := by
    have hi : Nat.card Y = Nat.card (Ici u.1) * Nat.card (Ici u.2) := up he hx
    rw [h₁, Ici_bot, Nat.card_univ] at hi
    exact Nat.eq_of_mul_eq_mul_right Nat.card_pos (hi.symm.trans (Nat.one_mul _).symm)
  have hm (y : Y) : (e (x, y)).1 = u.1 := by
    have : Subsingleton (Ici u.1) := Finite.card_le_one_iff_subsingleton.mp h₂.le
    exact congrArg Subtype.val (Subsingleton.elim
      (⟨(e (x, y)).1, ((he (x, ⊥) (x, y)).mpr ⟨le_rfl, bot_le⟩).1⟩ : Ici u.1)
      (⟨u.1, le_rfl⟩ : Ici u.1))
  let g (y : Y) := (e (x, y)).2
  have hg (y z : Y) : g y ≤ g z ↔ y ≤ z :=
    ⟨fun h ↦ ((he (x, y) (x, z)).mp ⟨(hm y).le.trans (hm z).ge, h⟩).2,
      fun h ↦ ((he (x, y) (x, z)).mpr ⟨le_rfl, h⟩).2⟩
  have hi : Function.Injective g := fun y z h ↦ le_antisymm
    ((hg _ _).mp h.le) ((hg _ _).mp h.ge)
  exact ⟨Equiv.ofBijective g ⟨hi, Finite.surjective_of_injective hi⟩, hg, fun _ ↦ rfl⟩

/-- An order automorphism of the product acts separately on the factors. -/
theorem split [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X] [PreconnectedSpace X]
    (hx : ShortLeaf X) (hy : FilterDivisibility Y) (he : PreservesOrder e) :
    ∃ (f : Equiv.Perm X) (g : Equiv.Perm Y), PreservesOrder f ∧ PreservesOrder g ∧
      ∀ x y, e (x, y) = (f x, g y) := by
  obtain ⟨a, ha, ht⟩ := hx
  obtain ⟨g, hg, h⟩ := first_column he hy ha ht
  have hm (x : X) : Matches e g x := (propagate he hg
    (FiniteT0.preconnectedSpace_iff_comparability.mp inferInstance a x)).mp h
  let f (x : X) := (e (x, ⊥)).1
  have hf (x z : X) : f x ≤ f z ↔ x ≤ z :=
    ⟨fun h ↦ ((he (x, ⊥) (z, ⊥)).mp ⟨h, (hm x ⊥).le.trans (hm z ⊥).ge⟩).1,
      fun h ↦ ((he (x, ⊥) (z, ⊥)).mpr ⟨h, le_rfl⟩).1⟩
  have hi : Function.Injective f := fun x z h ↦ le_antisymm
    ((hf _ _).mp h.le) ((hf _ _).mp h.ge)
  exact ⟨Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩, g, hf, hg,
    fun x y ↦ Prod.ext (fst_fixed he (hm x) y) (hm x y)⟩

end Columns

namespace Columns

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] [OrderBot Y]
  [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]
  [Finite X] [Finite Y] [PreconnectedSpace X]

/-- For the topology of upper sets, factor recognition determines each
homeomorphism as a product. -/
theorem homeomorph_split (hx : ShortLeaf X) (hy : FilterDivisibility Y)
    (e : X × Y ≃ₜ X × Y) : ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g := by
  let : Topology.IsUpperSet (X × Y) := Topology.IsUpperSet.prod
  obtain ⟨f, g, hf, hg, he⟩ := split hx hy (preservesOrder_toEquiv e)
  exact ⟨toHomeomorph f hf, toHomeomorph g hg, Homeomorph.ext fun p ↦ he p.1 p.2⟩


/-- The product is rigid precisely when both factors are rigid. -/
theorem rigid (hx : ShortLeaf X) (hy : FilterDivisibility Y) :
    RigidSpace (X × Y) ↔ RigidSpace X ∧ RigidSpace Y := by
  constructor
  · intro h
    obtain ⟨x, _⟩ := hx
    exact ⟨⟨fun f ↦ Homeomorph.ext fun y ↦ congrArg Prod.fst
      (DFunLike.congr_fun (h.out (f.prodCongr (Homeomorph.refl Y))) (y, ⊥))⟩,
      ⟨fun g ↦ Homeomorph.ext fun z ↦ congrArg Prod.snd
        (DFunLike.congr_fun (h.out ((Homeomorph.refl X).prodCongr g)) (x, z))⟩⟩
  rintro ⟨hf, hg⟩
  constructor
  intro e
  obtain ⟨f, g, rfl⟩ := homeomorph_split hx hy e
  rw [hf.out f, hg.out g]
  rfl

/-- The two homeomorphism groups commute coordinatewise. -/
theorem abelian (hx : ShortLeaf X) (hy : FilterDivisibility Y) :
    AbelianHomeomorphismGroup (X × Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y := by
  constructor
  · intro h
    obtain ⟨x, _⟩ := hx
    exact ⟨⟨fun f g ↦ Homeomorph.ext fun y ↦ congrArg Prod.fst
      (DFunLike.congr_fun (h.out (f.prodCongr (Homeomorph.refl Y))
        (g.prodCongr (Homeomorph.refl Y))) (y, ⊥))⟩,
      ⟨fun f g ↦ Homeomorph.ext fun z ↦ congrArg Prod.snd
        (DFunLike.congr_fun (h.out ((Homeomorph.refl X).prodCongr f)
          ((Homeomorph.refl X).prodCongr g)) (x, z))⟩⟩
  rintro ⟨hf, hg⟩
  constructor
  intro e d
  obtain ⟨f, g, rfl⟩ := homeomorph_split hx hy e
  obtain ⟨u, v, rfl⟩ := homeomorph_split hx hy d
  exact Homeomorph.ext fun p ↦ Prod.ext
    (DFunLike.congr_fun (hf.out f u) p.1) (DFunLike.congr_fun (hg.out g v) p.2)

/-- The root in the second factor is fixed by every order automorphism. -/
theorem hfpp (hx : ShortLeaf X) (hy : FilterDivisibility Y) :
    HomeomorphismFixedPointProperty (X × Y) ↔ HomeomorphismFixedPointProperty X := by
  constructor
  · intro h
    constructor
    intro f
    obtain ⟨p, hp⟩ := h.out (f.prodCongr (Homeomorph.refl Y))
    exact ⟨p.1, congrArg Prod.fst hp⟩
  intro h
  constructor
  intro e
  obtain ⟨f, g, rfl⟩ := homeomorph_split hx hy e
  obtain ⟨x, hx⟩ := h.out f
  have hg : g ⊥ = ⊥ := by
    apply le_bot_iff.mp
    have h' : g ⊥ ≤ g (g.symm ⊥) := (preservesOrder_toEquiv g _ _).mpr bot_le
    rwa [g.apply_symm_apply] at h'
  exact ⟨(x, ⊥), Prod.ext hx hg⟩

/-- Trivial point stabilizers in the two factors give one in the product. -/
theorem stabilizers (hx : ShortLeaf X) (hy : FilterDivisibility Y) :
    Stabilizers (X × Y) ↔ Stabilizers X ∨ Stabilizers Y := by
  constructor
  · intro h
    by_contra! hn
    obtain ⟨hx', hy'⟩ := hn
    unfold Stabilizers at hx' hy'
    push Not at hx' hy'
    obtain ⟨x, hfx⟩ := hx'
    obtain ⟨y, hgy⟩ := hy'
    obtain ⟨e, he, hne⟩ := h (x, y)
    obtain ⟨f, g, rfl⟩ := homeomorph_split hx hy e
    exact hne (by rw [hfx f (congrArg Prod.fst he), hgy g (congrArg Prod.snd he)]; rfl)
  rintro (h | h) ⟨x, y⟩
  · obtain ⟨f, hf, hn⟩ := h x
    exact ⟨f.prodCongr (Homeomorph.refl _), Prod.ext hf rfl, fun he ↦
      hn (Homeomorph.ext fun u ↦ congrArg Prod.fst (DFunLike.congr_fun he (u, y)))⟩
  obtain ⟨g, hg, hn⟩ := h y
  exact ⟨(Homeomorph.refl _).prodCongr g, Prod.ext rfl hg, fun he ↦
    hn (Homeomorph.ext fun v ↦ congrArg Prod.snd (DFunLike.congr_fun he (x, v)))⟩

end Columns

end TopologyByExample.FinitePoset.Extended
