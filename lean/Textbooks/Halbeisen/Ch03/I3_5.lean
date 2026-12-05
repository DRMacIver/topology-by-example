/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.5: transfinite induction for arbitrary predicates

The item is the principle of induction along the ordinals: if a property holds of an ordinal whenever it
holds of all its members, then it holds of every ordinal. The book states it for an arbitrary first-order
formula with one free variable. Here the formula becomes an arbitrary predicate `φ` on pure sets (the
reading of the book's schemata fixed for this chapter), and the class of ordinals is the glossary's
`omegaClass`, so "`α ∈ Ω`" is `α.IsOrdinal`. The statement is made on `ZFSet`, since it is about which
sets are ordinal and which sets are members of an ordinal.

The book derives this corollary from its Transfinite Induction Theorem (Theorem 3.4), which is not
formalized here. The proof is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.5. For every predicate on pure sets: if it holds of each ordinal whenever it holds of all
members of that ordinal, then it holds of every ordinal. -/
theorem ordinal_induction (φ : ZFSet.{u} → Prop)
    (hstep : ∀ α ∈ omegaClass.{u}, (∀ β ∈ α, φ β) → φ α) :
    ∀ α ∈ omegaClass.{u}, φ α := by
  sorry

end Halbeisen
