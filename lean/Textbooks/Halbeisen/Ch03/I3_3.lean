/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.3: successors of ordinals and the limit dichotomy

The item has two parts, both about pure sets, so they are stated on `ZFSet.{u}`. Ordinals are the sets
satisfying `ZFSet.IsOrdinal`, and the book's `α + 1` for an ordinal `α` is the set `α ∪ {α}`, rendered as
the glossary's `ZFSet.succ α`. Part (a) says that if `α` is a member of the ordinal `β`, then `α + 1` is a
subset of `β`; the book's gloss that `α + 1` is the least ordinal containing `α` is stated as a second
theorem, with the three facts it asserts (that `α + 1` is an ordinal, that it contains `α`, and that it is
contained in every ordinal containing `α`). Part (b) says that every ordinal is either equal to the union of
its members or is a successor `β + 1` of an ordinal `β`; the book's union `⋃α` is Mathlib's `ZFSet.sUnion`.

The statement adds no hypothesis. The "least ordinal" gloss is a restatement of part (a) together with the
fact, proved in item 3.2, that the successor of an ordinal is an ordinal; that fact is included as a
conjunct and its proof is left to the proof stage. Nothing in the item is deferred.

The book's proofs are not formalized here; they are left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.3.(a). If `α` is a member of the ordinal `β`, then the successor of `α` is a subset of `β`. -/
theorem succ_subset_of_mem_of_isOrdinal (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (h : α ∈ β) : ZFSet.succ α ⊆ β := by
  sorry

/-- Halbeisen 3.3.(a), gloss. For an ordinal `α`, the successor of `α` is an ordinal containing `α`, and
it is contained in every ordinal that contains `α`; so it is the least such ordinal. -/
theorem succ_isOrdinal_mem_and_subset_of_least (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    (ZFSet.succ α).IsOrdinal ∧ α ∈ ZFSet.succ α ∧
      ∀ β : ZFSet.{u}, β.IsOrdinal → α ∈ β → ZFSet.succ α ⊆ β := by
  sorry

/-- Halbeisen 3.3.(b). Every ordinal is either equal to the union of its members or is the successor of
some ordinal. -/
theorem eq_sUnion_or_succ_of_isOrdinal (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    α = ZFSet.sUnion α ∨ ∃ β : ZFSet.{u}, β.IsOrdinal ∧ α = ZFSet.succ β := by
  sorry

end Halbeisen
