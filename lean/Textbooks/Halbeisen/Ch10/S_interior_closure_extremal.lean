/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.interior_closure_extremal: the interior is the largest open subset, the closure the smallest closed superset

The book points out, for a subset `A` of a topological space, that the interior `A°` is an extremal open set
inside `A` and the closure `Ā` an extremal closed set around `A`, two facts left to the reader. The two facts are
stated as two theorems. Each has three parts: the set in question is open (respectively closed), it lies
between the given set and the appropriate bound, and it is extremal among the open subsets of `A` (respectively
the closed supersets of `A`). The interior and closure are Mathlib's `interior` and `closure`, which the
glossary identifies with the book's formulas. No degenerate case or reading choice arises, and no hypothesis
is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 10.S.interior_closure_extremal. The interior of a subset of a topological space is open, is
contained in the subset, and contains every open subset of the subset. -/
theorem interior_largest_open_subset {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsOpen (interior A) ∧ interior A ⊆ A ∧ ∀ O : Set X, IsOpen O → O ⊆ A → O ⊆ interior A :=
  ⟨isOpen_interior, interior_subset, fun _ hO hOA => interior_maximal hOA hO⟩

/-- Halbeisen 10.S.interior_closure_extremal. The closure of a subset of a topological space is closed,
contains the subset, and is contained in every closed set that contains the subset. -/
theorem closure_smallest_closed_superset {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsClosed (closure A) ∧ A ⊆ closure A ∧ ∀ C : Set X, IsClosed C → A ⊆ C → closure A ⊆ C :=
  ⟨isClosed_closure, subset_closure, fun _ hC hAC => closure_minimal hAC hC⟩

end Halbeisen
