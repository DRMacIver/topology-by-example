/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.nowhere_dense_closure: nowhere dense sets of the Baire space lie in closed nowhere dense sets

The item remarks that every nowhere dense subset of the Baire space `ℕ → ℕ` is contained in a closed nowhere
dense set; equivalently, taking topological closures keeps a nowhere dense set nowhere dense. The Lean statements use the
glossary's `IsNowhereDenseSet` (Chapter 10's notion at `ℕ → ℕ`) and `IsBaireClosed` (the book's closed sets,
bridged to Mathlib's `IsClosed`), with Mathlib's `closure` for the topological closure in the product topology.
The first statement is the closure claim, and the second is the existence claim, stated for the closure as its
witness. Mathlib's `IsNowhereDense.closure` is the counterpart of the closure claim.

The item gives no argument, so both statements are proved here directly from Mathlib's `IsNowhereDense.closure`, which says
that closing off a nowhere dense set leaves it nowhere dense, transported along the glossary's bridge `isNowhereDenseSet_iff`. The closure is
closed, and it contains the original set, which gives the second statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.nowhere_dense_closure. The closure of a nowhere dense subset of the Baire space is nowhere
dense. -/
theorem isNowhereDenseSet_closure (A : Set (ℕ → ℕ)) (hA : IsNowhereDenseSet A) :
    IsNowhereDenseSet (closure A) := by
  rw [isNowhereDenseSet_iff] at hA ⊢
  exact hA.closure

/-- Halbeisen 22.S.nowhere_dense_closure. Every nowhere dense subset of the Baire space is contained in a closed
nowhere dense subset of the Baire space. -/
theorem exists_closed_nowhere_dense_superset (A : Set (ℕ → ℕ)) (hA : IsNowhereDenseSet A) :
    ∃ C : Set (ℕ → ℕ), IsBaireClosed C ∧ IsNowhereDenseSet C ∧ A ⊆ C := by
  refine ⟨closure A, (isBaireClosed_iff_isClosed _).2 isClosed_closure,
    isNowhereDenseSet_closure A hA, subset_closure⟩

end Halbeisen
