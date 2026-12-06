/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03
import Halbeisen.Ch03.I3_25

/-!
# Halbeisen 3.26: powers and finite sequences of an infinite cardinal

The item lists three facts about an infinite cardinal `κ`: the power of `κ` to any successor
exponent `n + 1` with `n` a natural number is `κ`; the set of finite sequences with terms in a set
of size `κ` again has size `κ`; and `κ ^ κ = 2 ^ κ`. The book's `κ` is an initial ordinal read as a
set, and its `seq(κ)` is the set of finite sequences over that set. Here `κ` is a Mathlib cardinal
and the sequences are taken over an arbitrary set `A` with `#A = κ`; this is the same claim up to
bijection, so the statement is at the type level of the chapter. Infinity is the glossary's
`IsInfiniteCardinal`, cardinal powers are Mathlib's on `Cardinal`, and `seq(A)` is the glossary's
`finiteSeqs A`.

The first part is proved by induction on the exponent, using the product theorem of item 3.25
(imported from `I3_25`) for the step `κ * κ = κ`. The second part identifies the finite sequences
over `A` with the lists over `A`, whose cardinality is that of `A`. The third part is Mathlib's
`κ ^ κ = 2 ^ κ` for infinite `κ`, which the book proves by counting graphs of functions.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.26(a). For an infinite cardinal `κ` and every natural number `n`, the cardinal
power of `κ` to the exponent `n + 1` is `κ`. -/
theorem cardinal_pow_succ_nat_eq {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) (n : ℕ) :
    κ ^ ((n + 1 : ℕ) : Cardinal.{u}) = κ := by
  induction n with
  | zero => simp [Cardinal.power_one]
  | succ k ih =>
    rw [show ((k + 1 + 1 : ℕ) : Cardinal.{u}) = ((k + 1 : ℕ) : Cardinal.{u}) + 1 from
      Nat.cast_succ (k + 1), Cardinal.power_add, ih, Cardinal.power_one]
    exact mul_self_eq_self_of_isInfiniteCardinal κ hκ

/-- Restricting a list of members of `A` to its values and then re-attaching the membership proofs
recovers the list. -/
private theorem private_map_val_pmap_mk {α : Type u} {A : Set α} :
    ∀ (l : List α) (h : ∀ a ∈ l, a ∈ A),
      (l.pmap (fun a ha => (⟨a, ha⟩ : A)) h).map Subtype.val = l
  | [], _ => rfl
  | a :: l, h => by
    simp only [List.pmap, List.map_cons, List.cons.injEq, true_and]
    exact private_map_val_pmap_mk l _

/-- Halbeisen 3.26(b). For an infinite cardinal `κ` and any set `A` of cardinality `κ`, the set of
finite sequences with terms in `A` has cardinality `κ`. The book's `seq(κ)` is the case of a set
`κ` of that size. -/
theorem card_finiteSeqs_eq {α : Type u} {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ)
    (A : Set α) (hA : Cardinal.mk A = κ) :
    Cardinal.mk (finiteSeqs A) = κ := by
  have hinf : Cardinal.aleph0 ≤ Cardinal.mk A := by
    rw [hA]
    exact (isInfiniteCardinal_iff κ).1 hκ
  have : Infinite A :=Cardinal.aleph0_le_mk_iff.1 hinf
  have hlist : Cardinal.mk (List A) = κ := by
    rw [Cardinal.mk_list_eq_mk A, hA]
  rw [← hlist]
  -- Sequences over `A` correspond to lists over `A`: a list of elements of `A` is a finite
  -- sequence with terms in `A` after forgetting the membership proofs, and conversely.
  let f : List A → finiteSeqs A := fun l =>
    ⟨l.map Subtype.val, fun a ha => by
      obtain ⟨b, -, rfl⟩ := List.mem_map.1 ha
      exact b.2⟩
  have finj : Function.Injective f := by
    intro l₁ l₂ h
    exact List.map_injective_iff.2 Subtype.val_injective (congrArg Subtype.val h)
  let g : finiteSeqs A → List A := fun l =>
    l.1.pmap (fun a ha => (⟨a, ha⟩ : A)) (fun a ha => l.2 a ha)
  have ginj : Function.Injective g := by
    intro l₁ l₂ h
    apply Subtype.ext
    have h' := congrArg (List.map Subtype.val) h
    rwa [private_map_val_pmap_mk, private_map_val_pmap_mk] at h'
  exact le_antisymm (Cardinal.mk_le_of_injective ginj) (Cardinal.mk_le_of_injective finj)

/-- Halbeisen 3.26(c). For an infinite cardinal `κ`, the cardinal power `κ ^ κ` equals `2 ^ κ`. -/
theorem cardinal_pow_self_eq_two_pow {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    κ ^ κ = (2 : Cardinal.{u}) ^ κ :=
  Cardinal.power_self_eq ((isInfiniteCardinal_iff κ).1 hκ)

end Halbeisen
