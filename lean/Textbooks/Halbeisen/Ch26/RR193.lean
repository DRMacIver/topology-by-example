/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen, Related Result 193: Matet forcing

This file renders Matet's forcing notion, which the item introduces without proof. Its conditions are pairs
`(s, A)` with `s` a finite set of naturals and `A` an infinite family of finite sets, where every element of `s`
lies below every element of every member of `A`. The order is given by a finite-set condition on the stem and an
existential and universal clause on the families. The book's `max(s) < min(a)` is read as "every element of `s`
is below every element of `a`", which is vacuous when `s` or `a` is empty; the alternative reading, which requires
the members of `A` to be nonempty, is not chosen. The definitions are local because only this item uses them.
The order is a relation on pairs; the book's claim that the result is a forcing notion is recorded as a
related-result statement, with the Chapter 15 meaning of a forcing notion (a preorder with a weakest condition,
in which every condition has two incompatible extensions) written out through the order on pairs. The item's literature pointers to
Brendle and Eisworth are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The conditions of Matet forcing: pairs `(s, A)` with `A` an infinite family of finite sets, such that every
element of `s` is below every element of every member of `A`. -/
def MatetCondition : Set (Finset ℕ × Set (Finset ℕ)) :=
  {p | p.2.Infinite ∧ ∀ a ∈ p.2, ∀ n ∈ p.1, ∀ m ∈ a, n < m}

-- LOCAL DEF
/-- Matet forcing, as the type of its conditions. -/
def MatetForcing : Type := {p : Finset ℕ × Set (Finset ℕ) // p ∈ MatetCondition}

-- LOCAL DEF
/-- The order on pairs in Matet forcing. Here `MatetLE p q` says that `q` is stronger than `p`: the stem of `p`
is contained in that of `q`, the difference of the stems is a union of members of `p`'s family, and every member
of `q`'s family is a union of members of `p`'s family. -/
def MatetLE (p q : Finset ℕ × Set (Finset ℕ)) : Prop :=
  p.1 ⊆ q.1 ∧
    (∃ A' ⊆ p.2, ((q.1 \ p.1 : Finset ℕ) : Set ℕ) = ⋃ a ∈ A', (a : Set ℕ)) ∧
    ∀ b ∈ q.2, ∃ A' ⊆ p.2, (b : Set ℕ) = ⋃ a ∈ A', (a : Set ℕ)

/-- Halbeisen, Related Result 193. Matet forcing is a forcing notion in the sense of Chapter 15: its order is
reflexive and transitive, there is a condition below every condition, and every condition has two
extensions with no common extension. The order is written out through `MatetLE`, since no preorder instance
is built on `MatetForcing`. The book asserts this by calling the notion a forcing notion, without proof. -/
def RelatedResult.matet_forcing_is_forcing_notion : Prop :=
  (∀ p : MatetForcing, MatetLE p.1 p.1) ∧
    (∀ p q r : MatetForcing, MatetLE p.1 q.1 → MatetLE q.1 r.1 → MatetLE p.1 r.1) ∧
    (∃ p₀ : MatetForcing, ∀ q : MatetForcing, MatetLE p₀.1 q.1) ∧
    ∀ p : MatetForcing, ∃ q₁ q₂ : MatetForcing, MatetLE p.1 q₁.1 ∧ MatetLE p.1 q₂.1 ∧
      ¬∃ r : MatetForcing, MatetLE q₁.1 r.1 ∧ MatetLE q₂.1 r.1

end Halbeisen
