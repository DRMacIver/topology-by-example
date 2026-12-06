/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.2: basic properties of the class of ordinals

The item collects four facts about the class `Ω` of all ordinals, rendered as the glossary's `omegaClass`
(`α ∈ Ω` is `α.IsOrdinal`). Part (a) is trichotomy for two ordinals, with the three cases shown to be mutually
exclusive. Part (b) says that members of ordinals are ordinals, and part (c) that the successor `α ∪ {α}` of an
ordinal is an ordinal. Part (d) says that `Ω` is transitive, that it is ordered by `∈`, and that every non-empty
sub-collection of `Ω` has an `∈`-minimal element. The last claim is split into three theorems, one for each of the
three properties listed in the item's "more precisely" sentence. Sub-collections in (d) are glossary classes
`ZFClass`, so the statement covers arbitrary classes, not only sets. No hypothesis is added.

The proofs reuse Mathlib's development of ordinals as von Neumann sets: trichotomy, the fact that members of
ordinals are ordinals, and that `insert α α` is an ordinal when `α` is one. The minimal-element claim needs only
the foundation property of `∈` on `ZFSet`, applied to the class `C` directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.2(a). For ordinals `α` and `β`, one of `α ∈ β`, `α = β`, `β ∈ α` holds, and any two of
these cases exclude each other. -/
theorem ordinal_trichotomy_exclusive (α β : ZFSet.{u}) (hα : α ∈ omegaClass.{u})
    (hβ : β ∈ omegaClass.{u}) :
    (α ∈ β ∨ α = β ∨ β ∈ α) ∧ ¬ (α ∈ β ∧ α = β) ∧ ¬ (α ∈ β ∧ β ∈ α) ∧ ¬ (α = β ∧ β ∈ α) := by
  have hα' : α.IsOrdinal := hα
  have hβ' : β.IsOrdinal := hβ
  refine ⟨hα'.mem_trichotomous hβ', ?_, ?_, ?_⟩
  · rintro ⟨h1, rfl⟩
    exact ZFSet.mem_irrefl _ h1
  · rintro ⟨h1, h2⟩
    exact ZFSet.mem_irrefl α (hα'.mem_trans h1 h2)
  · rintro ⟨rfl, h2⟩
    exact ZFSet.mem_irrefl _ h2

/-- Halbeisen 3.2(b). If `α ∈ β` and `β` is an ordinal, then `α` is an ordinal. -/
theorem mem_omegaClass_of_mem_of_mem_omegaClass (α β : ZFSet.{u}) (hαβ : α ∈ β)
    (hβ : β ∈ omegaClass.{u}) : α ∈ omegaClass.{u} := by
  have hβ' : β.IsOrdinal := hβ
  show α.IsOrdinal
  exact hβ'.mem hαβ

/-- Halbeisen 3.2(c). If `α` is an ordinal, then so is `α ∪ {α}`. -/
theorem union_singleton_mem_omegaClass (α : ZFSet.{u}) (hα : α ∈ omegaClass.{u}) :
    α ∪ {α} ∈ omegaClass.{u} := by
  have hα' : α.IsOrdinal := hα
  have h : α ∪ {α} = insert α α := ZFSet.succ_eq_insert α
  show (α ∪ {α}).IsOrdinal
  rw [h]
  exact ZFSet.isOrdinal_succ hα'

/-- Halbeisen 3.2(d), transitivity. Every member of an ordinal is a subset of the class `Ω`: each
element of an element of `Ω` lies in `Ω`. -/
theorem omegaClass_transitive :
    ∀ x : ZFSet.{u}, x ∈ omegaClass.{u} → ∀ y ∈ x, y ∈ omegaClass.{u} := by
  intro x hx y hy
  have hx' : x.IsOrdinal := hx
  show y.IsOrdinal
  exact hx'.mem hy

/-- Halbeisen 3.2(d), ordering. Any two ordinals are related by `∈` in one direction, or are equal. -/
theorem omegaClass_ordered_by_mem :
    ∀ α : ZFSet.{u}, α ∈ omegaClass.{u} → ∀ β : ZFSet.{u}, β ∈ omegaClass.{u} →
      α ∈ β ∨ α = β ∨ β ∈ α := by
  intro α hα β hβ
  have hα' : α.IsOrdinal := hα
  have hβ' : β.IsOrdinal := hβ
  exact hα'.mem_trichotomous hβ'

/-- Halbeisen 3.2(d), minimal elements. Every non-empty class `C` contained in `Ω` has an `∈`-minimal
element, that is, a member `z` of `C` with no member of `z` lying in `C`. -/
theorem omegaClass_exists_mem_minimal (C : ZFClass.{u}) (hC : C ⊆ omegaClass.{u})
    (hne : C.Nonempty) : ∃ z ∈ C, ∀ y ∈ z, y ∉ C := by
  -- The minimality argument itself does not need `C ⊆ Ω`; the hypothesis is only restated here.
  have _hCsub : C ⊆ omegaClass.{u} := hC
  obtain ⟨z, hzC, hmin⟩ := ZFSet.mem_wf.has_min C hne
  exact ⟨z, hzC, fun y hy hyC => hmin y hyC hy⟩

end Halbeisen
