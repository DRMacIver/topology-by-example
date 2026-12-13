/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ConstructionsSum

/-!
# Automorphisms of two copies of a finite rigid space

An order automorphism of a finite disjoint sum induces a permutation on the
first summand by first return. Comparable points remain in the same summand
at every iterate, so they have equal return times. The same holds if their
images are comparable, by running the permutation backwards.

Consequently, when the summand is rigid, every automorphism of its double
acts on each pair of corresponding points by the identity or a swap.
This works even if the summand has several connected components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastReturn

open Sum

variable {X : Type*} [PartialOrder X] [Finite X] {e : Equiv.Perm (X ⊕ X)}

omit [Finite X] in
private theorem orderPow (he : PreservesOrder e) (n : ℕ) : PreservesOrder (e ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact fun _ _ ↦ Iff.rfl
  | succ n ih => rw [pow_succ]; exact ih.mul he

omit [PartialOrder X] in
private theorem first (e : Equiv.Perm (X ⊕ X)) (x : X) :
    ∃ (n : ℕ) (y : X), 0 < n ∧ (e ^ n) (inl x) = inl y ∧
      ∀ m, 0 < m → (∃ z, (e ^ m) (inl x) = inl z) → n ≤ m := by
  classical
  have ex : ∃ n : ℕ, 0 < n ∧ ∃ z, (e ^ n) (inl x) = inl z := by
    obtain ⟨n, hn, hp⟩ := (isOfFinOrder_of_finite e).exists_pow_eq_one
    exact ⟨n, hn, x, by rw [hp]; rfl⟩
  obtain ⟨hn, y, hy⟩ := Nat.find_spec ex
  exact ⟨Nat.find ex, y, hn, hy, fun _ hm hz ↦ Nat.find_min' ex ⟨hm, hz⟩⟩

omit [Finite X] in
private theorem sameSide {a : X ⊕ X} {x : X} (h : a ≤ inl x ∨ inl x ≤ a) :
    ∃ y, a = inl y := by
  cases a with
  | inl y => exact ⟨y, rfl⟩
  | inr y => simp at h

private theorem fixed (he : PreservesOrder e) (hr : OrderRigid X)
    {a b : X} (hab : e (inl a) = inl b) : b = a := by
  choose t f hp hf least using first e
  have forward (x y : X) (h : x ≤ y ∨ y ≤ x) : t x ≤ t y := by
    apply least x _ (hp y)
    apply sameSide (x := f y)
    rw [← hf, orderPow he, orderPow he, inl_le_inl_iff, inl_le_inl_iff]
    exact h
  have backward (x y : X) (h : f x ≤ f y ∨ f y ≤ f x) : t x ≤ t y := by
    by_contra! hlt
    have hd : 0 < t x - t y := Nat.sub_pos_of_lt hlt
    have hh : (e ^ t x) (inl x) ≤ (e ^ t y) (inl y) ∨
        (e ^ t y) (inl y) ≤ (e ^ t x) (inl x) := by
      rwa [hf, hf, inl_le_inl_iff, inl_le_inl_iff]
    have eq : e ^ t x = e ^ t y * e ^ (t x - t y) := by
      rw [← pow_add, Nat.add_sub_of_le hlt.le]
    rw [eq, Equiv.Perm.mul_apply, orderPow he, orderPow he] at hh
    exact (Nat.sub_lt (hp x) (hp y)).not_ge (least x _ hd (sameSide hh))
  have ord (x y : X) : f x ≤ f y ↔ x ≤ y := by
    have step (eq : t x = t y) : f x ≤ f y ↔ x ≤ y := by
      rw [← inl_le_inl_iff (β := X), ← hf, ← hf, eq, orderPow he, inl_le_inl_iff]
    exact ⟨fun h ↦ (step (le_antisymm (backward x y (.inl h)) (backward y x (.inr h)))).mp h,
      fun h ↦ (step (le_antisymm (forward x y (.inl h)) (forward y x (.inr h)))).mpr h⟩
  have inj : Function.Injective f := fun x y h ↦
    le_antisymm ((ord x y).mp h.le) ((ord y x).mp h.ge)
  let g := Equiv.ofBijective f ⟨inj, Finite.surjective_of_injective inj⟩
  have hfa : f a = a := hr g ord a
  have h1 := least a 1 Nat.one_pos ⟨b, by rwa [pow_one]⟩
  have eq := hf a
  rw [show t a = 1 from le_antisymm h1 (hp a), pow_one, hab, hfa] at eq
  exact inl_injective eq

private theorem pair (he : PreservesOrder e) (hr : OrderRigid X) (x : X) :
    (e (inl x) = inl x ∧ e (inr x) = inr x) ∨ (e (inl x) = inr x ∧ e (inr x) = inl x) := by
  have left (g : Equiv.Perm (X ⊕ X)) (hg : PreservesOrder g) :
      g (inl x) = inl x ∨ g (inl x) = inr x := by
    cases h : g (inl x) with
    | inl y => exact .inl (congrArg inl (fixed hg hr h))
    | inr y =>
      have eq : (sumSwap X * g) (inl x) = inl y := by rw [Equiv.Perm.mul_apply, h]; rfl
      exact .inr (congrArg inr (fixed (preservesOrder_sumSwap.mul hg) hr eq))
  have right : e (inr x) = inl x ∨ e (inr x) = inr x :=
    left (e * sumSwap X) (he.mul preservesOrder_sumSwap)
  rcases left e he with a | a <;> rcases right with b | b
  · exact absurd (e.injective (a.trans b.symm)) inl_ne_inr
  · exact .inl ⟨a, b⟩
  · exact .inr ⟨a, b⟩
  · exact absurd (e.injective (a.trans b.symm)) inl_ne_inr

/-- The automorphisms of the double of a finite rigid order commute. -/
theorem commute (hr : OrderRigid X) : OrderAutomorphismsCommute (X ⊕ X) := by
  intro f g hf hg x
  cases x with
  | inl x | inr x =>
    rcases pair hf hr x with ⟨a, b⟩ | ⟨a, b⟩ <;>
      rcases pair hg hr x with ⟨c, d⟩ | ⟨c, d⟩ <;> simp only [a, b, c, d]

end TopologyByExample.FinitePoset.FastReturn
