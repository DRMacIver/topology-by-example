/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch02

/-!
# Halbeisen 2.S.commutativity_independent_of_gt: commutativity is not decided by the group axioms

The book offers the commutativity sentence `∀x ∀y (x ∘ y = y ∘ x)` (the glossary object `gtCommutative`)
as a typical sentence independent of the group theory axioms GT, and remarks that there are both abelian
and non-abelian groups. The Lean statements take a model of GT to be a structure in the sense of the
glossary (`IsGTModel`, which reads GT₀–GT₂ directly in the operation and the constant), and the
commutativity sentence to hold in such a structure exactly when the operation is commutative. The
existence of abelian and of non-abelian models is formalized as two theorems, each with the existential
over types in universe `0`.

Not formalized (deferred): the claim that the commutativity sentence is independent of GT, meaning that
GT proves neither it nor its negation. This is a provability claim about the formal system, a deferred
meta claim, and it is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 2.S.commutativity_independent_of_gt. There is a model of GT in which the operation is
commutative, that is, a structure satisfying the three group axioms and the commutativity sentence. -/
theorem exists_abelian_gtModel :
    ∃ (α : Type) (op : α → α → α) (e : α), IsGTModel op e ∧ ∀ x y, op x y = op y x := by
  -- The integers under addition, written multiplicatively, form a group that is commutative.
  exact ⟨Multiplicative ℤ, fun x y => x * y, 1, isGTModel_of_group (Multiplicative ℤ),
    fun x y => mul_comm x y⟩

/-- Halbeisen 2.S.commutativity_independent_of_gt. There is a model of GT in which the operation is
not commutative, so the commutativity sentence fails in that model. -/
theorem exists_nonabelian_gtModel :
    ∃ (α : Type) (op : α → α → α) (e : α), IsGTModel op e ∧ ¬ ∀ x y, op x y = op y x := by
  -- The permutations of a three-element set form a group, and the transpositions (0 1) and (1 2)
  -- do not commute.
  refine ⟨Equiv.Perm (Fin 3), fun x y => x * y, 1, isGTModel_of_group (Equiv.Perm (Fin 3)),
    fun h => ?_⟩
  have h2 := h (Equiv.swap 0 1) (Equiv.swap 1 2)
  revert h2
  decide

end Halbeisen
