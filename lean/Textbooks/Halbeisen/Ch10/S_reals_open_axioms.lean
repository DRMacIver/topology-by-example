/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.reals_open_axioms: the open subsets of the real line satisfy the three topology conditions

The book leaves it to the reader to check that the open subsets of the real line satisfy the three
conditions (O1) to (O3) that define a topology. The family in question is `realOpenFamily`, the sets of
reals for which the glossary's `IsOpenReal` holds, and each condition is stated as its own theorem. The
conditions are stated in the book's form, not through Mathlib's `IsOpen`; the bridge `isOpenReal_iff` in
the glossary relates the two. No degenerate case or reading choice arises, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 10.S.reals_open_axioms. The family of open subsets of the real line, as a set of sets of
reals: the sets `O` for which `IsOpenReal O` holds. -/
def realOpenFamily : Set (Set ℝ) := {O | IsOpenReal O}

/-- Halbeisen 10.S.reals_open_axioms. Condition (O1): the empty set and the whole real line belong to the
family of open subsets of the real line. -/
theorem realOpenFamily_O1 : (∅ : Set ℝ) ∈ realOpenFamily ∧ (univ : Set ℝ) ∈ realOpenFamily :=
  ⟨(isOpenReal_iff _).2 isOpen_empty, (isOpenReal_iff _).2 isOpen_univ⟩

/-- Halbeisen 10.S.reals_open_axioms. Condition (O2): the intersection of two open subsets of the real line
is open. -/
theorem realOpenFamily_O2 :
    ∀ O₁ ∈ realOpenFamily, ∀ O₂ ∈ realOpenFamily, O₁ ∩ O₂ ∈ realOpenFamily :=
  fun _ h₁ _ h₂ => (isOpenReal_iff _).2 (((isOpenReal_iff _).1 h₁).inter ((isOpenReal_iff _).1 h₂))

/-- Halbeisen 10.S.reals_open_axioms. Condition (O3): for every subfamily of the family of open subsets of
the real line, the union of the subfamily is open. -/
theorem realOpenFamily_O3 :
    ∀ F : Set (Set ℝ), F ⊆ realOpenFamily → ⋃₀ F ∈ realOpenFamily :=
  fun _ hF => (isOpenReal_iff _).2 (isOpen_sUnion fun O hO => (isOpenReal_iff O).1 (hF hO))

end Halbeisen
