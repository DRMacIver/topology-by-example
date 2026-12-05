/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.k_lusin_unbounded: K-Lusin sets are the strongly unbounded sets

The remark says that the K-Lusin sets are exactly the uncountable subsets of the Baire space all of whose
uncountable subsets are unbounded, and that this is why they are called strongly unbounded. The Lean file
introduces the name `IsStronglyUnbounded` (a local definition, flagged) for that condition, using the
Chapter 9 notion `IsUnboundedFamily` of an unbounded family, and states one equivalence with the glossary
predicate `IsKLusinSet`. Both sides are predicates on subsets of `ℕ → ℕ`, and the equivalence holds for
every `X`, so no hypothesis is needed.

The closing comment of the remark, on the use of these sets in later forcing arguments, is motivation with
no definite claim. It is not formalized here (class
NO_FORMAL_CONTENT). The remark needs no Cited or Related Result proposition: its proof is omitted in the book
as obvious, and the statement is recorded with a placeholder proof for the statement stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.k_lusin_unbounded (the name "strongly unbounded" that the remark introduces). A set
`X ⊆ ω^ω` is strongly unbounded when it is uncountable and every uncountable subset of `X` is an unbounded
family in the sense of Chapter 9. new. -/
def IsStronglyUnbounded (X : Set (ℕ → ℕ)) : Prop :=
  ¬ X.Countable ∧ ∀ Y ⊆ X, ¬ Y.Countable → IsUnboundedFamily Y

/-- Halbeisen 29.S.k_lusin_unbounded. A set `X ⊆ ω^ω` is a K-Lusin set exactly when it is strongly unbounded,
that is, when it is uncountable and each of its uncountable subsets is unbounded. -/
theorem isKLusinSet_iff_isStronglyUnbounded (X : Set (ℕ → ℕ)) :
    IsKLusinSet X ↔ IsStronglyUnbounded X := by
  sorry

end Halbeisen
