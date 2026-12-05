/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.14: the Cantor–Bernstein theorem

The item says that if each of two arbitrary sets has cardinality at most that of the other, then the
two sets have the same cardinality. The sets are subsets of two types `α` and `β` in one universe, and
the cardinalities are Mathlib's `Cardinal.mk`, compared in `Cardinal.{u}` by `≤` and `=`. The book's
order on cardinalities is the glossary's `CardLE`, which is equivalent to Mathlib's `≤` on the
cardinals of the sets (`Halbeisen.cardLE_iff`); the statement uses Mathlib's order directly. The item
is type level, so no set-level vocabulary is involved. The proof does not go through the book's Lemma
3.13: the cardinals of the sets live in a linear order, which is antisymmetric, so the two inequalities
give the equality directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.14. For any two sets `A` and `B`, if the cardinality of `A` is at most that of `B`
and the cardinality of `B` is at most that of `A`, then `A` and `B` have the same cardinality. -/
theorem cantor_bernstein {α β : Type u} (A : Set α) (B : Set β)
    (h₁ : Cardinal.mk A ≤ Cardinal.mk B) (h₂ : Cardinal.mk B ≤ Cardinal.mk A) :
    Cardinal.mk A = Cardinal.mk B :=
  le_antisymm h₁ h₂

end Halbeisen
