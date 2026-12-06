/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.numerals_are_ordinals: the first finite numerals as explicit sets

This item builds the finite numerals as pure sets, starting from the empty set and taking successors
`n + 1 := n ∪ {n}`, and observes that these sets are ordinals. The Lean statements are about the
glossary's named object `natSet n`, the von Neumann ordinal of `n`, so each claim concerns that object.
The explicit forms `natSet 0 = ∅`, `natSet 1 = {∅}`, `natSet 2 = {∅, {∅}}` and `natSet 3 = {∅, {∅}, {∅, {∅}}}`
are stated for the first four numerals. The successor clause `natSet (n + 1) = ZFSet.succ (natSet n)`
records the construction the book uses for the numerals in general. The phrase "and so on" is read as
covering every natural number, giving `∀ n : ℕ, (natSet n).IsOrdinal`. The book's successor operator is
the glossary's `ZFSet.succ`, which is Mathlib's `insert x x`.

No claim of this item is deferred, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `0` is the empty set. -/
theorem numeral_zero_eq_empty : natSet.{u} 0 = ∅ := by
  rw [natSet_zero]

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `1` is the set whose only member is the empty
set. -/
theorem numeral_one_eq_singleton_empty : natSet.{u} 1 = ({∅} : ZFSet.{u}) := by
  rw [natSet_succ, natSet_zero, ZFSet.succ_eq_insert]
  rfl

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `2` is the set with the empty set and the
singleton of the empty set as its two members. -/
theorem numeral_two_eq_pair_empty_singleton :
    natSet.{u} 2 = ({∅, {∅}} : ZFSet.{u}) := by
  rw [natSet_succ, natSet_succ, natSet_zero, ZFSet.succ_eq_insert, ZFSet.succ_eq_insert]
  ext y
  simp [or_comm]

/-- Halbeisen 3.S.numerals_are_ordinals. The numeral `3` is the set whose three members are the
numerals `0`, `1` and `2`. -/
theorem numeral_three_eq_triple :
    natSet.{u} 3 = ({∅, {∅}, {∅, {∅}}} : ZFSet.{u}) := by
  rw [natSet_succ, numeral_two_eq_pair_empty_singleton, ZFSet.succ_eq_insert]
  ext y
  simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  tauto

/-- Halbeisen 3.S.numerals_are_ordinals. Each numeral `n + 1` is the successor of the numeral `n`,
namely `n ∪ {n}`. -/
theorem numeral_succ_eq_succ (n : ℕ) :
    natSet.{u} (n + 1) = ZFSet.succ (natSet.{u} n) := by
  rw [natSet_succ]

/-- Halbeisen 3.S.numerals_are_ordinals. Every finite numeral, as a set, is an ordinal. -/
theorem numeral_isOrdinal (n : ℕ) : (natSet.{u} n).IsOrdinal := by
  unfold natSet
  exact ZFSet.isOrdinal_toZFSet _

end Halbeisen
