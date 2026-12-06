/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.9: associativity of ordinal addition and multiplication

The item says that the two ordinal operations of addition and multiplication, as defined by the
book's recursive clauses, are associative. The operations are rendered by Mathlib's `+` and `*` on
`Ordinal.{u}`; the glossary's clause bridges (`ordinal_add_clauses`, `ordinal_mul_clauses`) identify
them with the book's operations. The identification relies on the uniqueness part of the book's
operation definitions (item 3.8), which this file does not restate. Both claims are stated, although
the book proves only the addition case and leaves multiplication to the reader. Both are proved by
citing Mathlib's associativity lemmas for its ordinal operations, rather than by reproducing the
book's induction on the third argument; the glossary bridges make these the book's operations.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.9. Ordinal addition is associative: for all ordinals `α`, `β`, `γ`, the sums
`(α + β) + γ` and `α + (β + γ)` agree. -/
theorem ordinal_add_assoc (α β γ : Ordinal.{u}) : (α + β) + γ = α + (β + γ) :=
  add_assoc α β γ

/-- Halbeisen 3.9. Ordinal multiplication is associative: for all ordinals `α`, `β`, `γ`, the products
`(α * β) * γ` and `α * (β * γ)` agree. -/
theorem ordinal_mul_assoc (α β γ : Ordinal.{u}) : (α * β) * γ = α * (β * γ) :=
  mul_assoc α β γ

end Halbeisen
