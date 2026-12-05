/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen, Related Result 40: local implications among the principles C_n

The Related Result compares global and local implications between the choice principles for indexed families
of `n`-element sets, and relates them to condition (L) on fixed point free group actions. The implications
between choice principles hold trivially when choice is available and are not stated here; neither are the
claims about provability in ZF. What is stated are the group-theoretic facts the book uses: `A_4` has
fixed point free actions on four and on three points but none on two, so the pair `⟨{2}, 4⟩` fails
condition (L); and for `n ≥ 5`, `A_n` has a fixed point free action on `n` points but none on a smaller
non-empty set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 40. The alternating group `A_4` admits a fixed-point-free action on the
four points `Fin 4`. -/
def RelatedResult.alternating_four_acts_on_four : Prop :=
  CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 4

/-- Halbeisen, Related Result 40. The alternating group `A_4` cannot act without fixed points on any set of
two elements. -/
def RelatedResult.alternating_four_no_action_on_two : Prop :=
  ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 2

/-- Halbeisen, Related Result 40. The alternating group `A_4` can act without fixed points on a set of three
elements; the book derives this from the local implication from `C_{2,3}` to `C_4`. -/
def RelatedResult.alternating_four_acts_on_three : Prop :=
  CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 3

/-- Halbeisen, Related Result 40. For `Z = {2}` and `n = 4` the pair does not satisfy condition (L),
witnessed by the alternating group `A_4`: `A_4` acts without fixed points on four points, and for no `m ∈ Z`
can it act without fixed points on `m` points. The book's standing requirement that `Z` be a finite set of
positive integers is stated as a conjunct; it holds for `{2}`. -/
def RelatedResult.not_satisfies_L_two_four.{w} : Prop :=
  (({2} : Set ℕ).Finite ∧ ∀ m ∈ ({2} : Set ℕ), 0 < m) ∧
    CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 4 ∧
    (∀ m ∈ ({2} : Set ℕ), ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) m) ∧
    ¬ SatisfiesConditionL.{w} ({2} : Set ℕ) 4

/-- Halbeisen, Related Result 40. For every `n ≥ 5`, the alternating group `A_n` acts without fixed points on
`n` points, and it cannot act without fixed points on any set of `m` elements with `0 < m < n`. The positivity
of `m` is the book's own convention on the sets `Z` in condition (L); the empty set admits the trivial action,
which the book does not intend to count. -/
def RelatedResult.alternating_acts_on_n_not_fewer : Prop :=
  ∀ n : ℕ, 5 ≤ n → CanActWithoutFixedPoints ↥(alternatingGroup (Fin n)) n ∧
    ∀ m : ℕ, 0 < m → m < n → ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin n)) m

end Halbeisen
