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
fact that the successor of an ordinal is an ordinal; that fact is included as a conjunct and is proved from
Mathlib's lemma for the successor of an ordinal. Nothing in the item is deferred.

The proofs follow the book's argument. Part (a) uses transitivity of `β`. Part (b) takes a member of `α`
that is not a member of `⋃α`, and compares its successor with `α` using trichotomy of ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.3.(a). If `α` is a member of the ordinal `β`, then the successor of `α` is a subset of `β`. -/
theorem succ_subset_of_mem_of_isOrdinal (α β : ZFSet.{u}) (hα : α.IsOrdinal) (hβ : β.IsOrdinal)
    (h : α ∈ β) : ZFSet.succ α ⊆ β := by
  intro y hy
  simp only [ZFSet.succ, ZFSet.mem_union, ZFSet.mem_singleton] at hy
  rcases hy with hy | rfl
  · -- `y` is a member of `α`, and `α` is a member of the transitive set `β`.
    exact hβ.mem_trans hy h
  · exact h

/-- Halbeisen 3.3.(a), gloss. For an ordinal `α`, the successor of `α` is an ordinal containing `α`, and
it is contained in every ordinal that contains `α`; so it is the least such ordinal. -/
theorem succ_isOrdinal_mem_and_subset_of_least (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    (ZFSet.succ α).IsOrdinal ∧ α ∈ ZFSet.succ α ∧
      ∀ β : ZFSet.{u}, β.IsOrdinal → α ∈ β → ZFSet.succ α ⊆ β := by
  refine ⟨?_, ?_, ?_⟩
  · rw [ZFSet.succ_eq_insert]
    exact ZFSet.isOrdinal_succ hα
  · simp [ZFSet.succ]
  · intro β hβ h
    exact succ_subset_of_mem_of_isOrdinal α β hα hβ h

/-- Halbeisen 3.3.(b). Every ordinal is either equal to the union of its members or is the successor of
some ordinal. -/
theorem eq_sUnion_or_succ_of_isOrdinal (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    α = ZFSet.sUnion α ∨ ∃ β : ZFSet.{u}, β.IsOrdinal ∧ α = ZFSet.succ β := by
  by_cases hEq : α = ZFSet.sUnion α
  · exact Or.inl hEq
  · right
    -- Transitivity of `α` gives `⋃α ⊆ α`.
    have hsub : ZFSet.sUnion α ⊆ α := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := ZFSet.mem_sUnion.1 hy
      exact hα.mem_trans hyz hz
    -- Since `α ≠ ⋃α`, some member of `α` is not a member of `⋃α`.
    have hex : ∃ x, x ∈ α ∧ x ∉ ZFSet.sUnion α := by
      by_contra hno
      simp only [not_exists, not_and, not_not] at hno
      exact hEq (ZFSet.ext fun y => ⟨fun hy => hno y hy, fun hy => hsub hy⟩)
    obtain ⟨β, hβα, hβU⟩ := hex
    have hβ' : β.IsOrdinal := hα.mem hβα
    refine ⟨β, hβ', ?_⟩
    have hγ : (ZFSet.succ β).IsOrdinal := by
      rw [ZFSet.succ_eq_insert]
      exact ZFSet.isOrdinal_succ hβ'
    have hβγ : β ∈ ZFSet.succ β := by simp [ZFSet.succ]
    rcases hα.mem_trichotomous hγ with h | h | h
    · -- `α ∈ β + 1` gives `α ∈ β` or `α = β`; each contradicts the ordinal `α`.
      simp only [ZFSet.succ, ZFSet.mem_union, ZFSet.mem_singleton] at h
      rcases h with h | h
      · exact absurd (hα.mem_trans h hβα) (ZFSet.mem_irrefl α)
      · rw [h] at hβα
        exact absurd hβα (ZFSet.mem_irrefl β)
    · exact h
    · -- `β + 1 ∈ α` puts `β` into `⋃α`, contrary to the choice of `β`.
      exact absurd (ZFSet.mem_sUnion_of_mem hβγ h) hβU

end Halbeisen
