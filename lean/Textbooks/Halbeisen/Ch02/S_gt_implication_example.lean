/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen 2.S.gt_implication_example: a left-inverse equation implies the right-inverse equation

This item is an example worked out in the text. It shows that, in the group-theory language, the
implication from `y ∘ x = e` to `x ∘ y = e` is a consequence of the three sentences GT₀, GT₁ and GT₂.
The book's proof works in an arbitrary model of GT, so the formalization states the claim in that
form: for every structure `(α, op, e)` satisfying the glossary predicate `Halbeisen.IsGTModel op e`,
and for all elements `x` and `y`, the equation `op y x = e` implies `op x y = e`. The glossary
predicate reads the three sentences in the structure, and the proof uses only those three clauses.

Deferred (not formalized): the formal provability statement `GT ⊢ (y ∘ x = e) → (x ∘ y = e)` (class
DEFERRED_META). The book reduces it to the model-theoretic statement above through its Completeness
Theorem, Theorem 2.3, which is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 2.S.gt_implication_example. In every model of GT, if `y ∘ x = e` then `x ∘ y = e`,
for all elements `x` and `y`. -/
theorem gt_right_inverse_of_left_inverse_eq {α : Type u} (op : α → α → α) (e : α)
    (h : IsGTModel op e) : ∀ x y : α, op y x = e → op x y = e := by
  obtain ⟨hassoc, hneut, hinv⟩ := h
  intro x y hxy
  -- take a left-inverse `ȳ` of `y`, then rewrite `x ∘ y` as `ȳ ∘ (y ∘ x) ∘ y`
  obtain ⟨z, hz⟩ := hinv y
  calc op x y = op (op z y) (op x y) := by rw [hz, hneut]
    _ = op z (op y (op x y)) := (hassoc z y (op x y)).symm
    _ = op z (op (op y x) y) := by rw [hassoc y x y]
    _ = op z (op e y) := by rw [hxy]
    _ = op z y := by rw [hneut y]
    _ = e := hz

end Halbeisen
