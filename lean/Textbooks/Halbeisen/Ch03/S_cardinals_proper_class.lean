/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cardinals_proper_class: the cardinals form a proper class

The item states that the cardinals, like the ordinals, form a proper class and not a set. The formal statement
says that the glossary class `cardinalClass`, whose members are the pure sets that are cardinals in the set-level
sense (von Neumann ordinals with initial rank), is not the coercion of any set; "is a set" is the glossary notion
`IsSetClass`. Equivalently, no pure set has exactly the cardinals as its members. The statement is about the
universe `ZFSet.{u}` and carries no added hypothesis. The proof is a Burali-Forti style argument: if the cardinals
formed a set `x`, the ranks of its members would be bounded by an ordinal `b`, yet the initial ordinal above `b`
is a cardinal, so it is a member of `x` whose rank exceeds `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinals_proper_class. The class of all cardinals is not a set: no pure set has exactly the
cardinals as its members. -/
theorem not_isSetClass_cardinalClass : ¬ IsSetClass.{u} ZFSet.cardinalClass.{u} := by
  rintro ⟨x, hx⟩
  -- The members of the set `x` have ranks bounded by some ordinal `b`: the family of their ranks is indexed by
  -- a small type, so it has an upper bound.
  obtain ⟨b, hb⟩ := Ordinal.bddAbove_of_small (s := Set.range fun z : ↥x => z.1.rank)
  have hbound : ∀ z : ZFSet.{u}, z ∈ x → z.rank ≤ b := fun z hz =>
    hb (Set.mem_range_self (⟨z, hz⟩ : ↥x))
  -- Above `b` there is an initial ordinal `κ`, the initial ordinal of the successor of the cardinality of `b`.
  have hlt : b < (Order.succ b.card).ord := Cardinal.lt_ord_succ_card b
  have hκ : Ordinal.IsInitial (Order.succ b.card).ord := Ordinal.isInitial_ord _
  -- Its von Neumann set is a cardinal, so it lies in the class of cardinals, hence in the set `x`.
  have hcard : ZFSet.IsCardinal (Order.succ b.card).ord.toZFSet :=
    (ZFSet.isCardinal_toZFSet_iff _).2 hκ
  have hz : (Order.succ b.card).ord.toZFSet ∈ x := by
    have h : (Order.succ b.card).ord.toZFSet ∈ (x : ZFClass.{u}) ↔
        (Order.succ b.card).ord.toZFSet ∈ ZFSet.cardinalClass.{u} := by
      rw [hx]
    exact h.2 hcard
  -- Its rank is `κ` itself, which must then be at most `b`: a contradiction.
  have hle := hbound _ hz
  rw [Ordinal.rank_toZFSet] at hle
  exact absurd hle (not_le.2 hlt)

end Halbeisen
