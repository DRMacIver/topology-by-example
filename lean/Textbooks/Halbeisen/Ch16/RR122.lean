/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen, Related Result 122: inaccessible cardinals

This file records the definition of an inaccessible cardinal and the claims that the Related Result
makes about it. The definition is the book's: an uncountable regular cardinal `κ` such that `2 ^ μ < κ`
for every cardinal `μ < κ`. It is stated here as a local definition, because the glossary has only
Mathlib's `Cardinal.IsInaccessible`, with a bridge theorem, and no definition in the book's form. The
letter `μ` ranges over cardinals, as the exponent `2 ^ μ` of cardinal arithmetic requires.

The Related Result makes one claim that is a statement of set theory without a model: an inaccessible
cardinal is a regular limit cardinal, which follows from Cantor's theorem. It is recorded as a
Prop-valued definition and is not proved. The remaining claims concern the models `H_ω` and `H_κ` and
what ZFC can prove. They are statements about satisfaction and provability, which the glossary does
not formalise, so they are recorded as deferred parts of this item and not stated.

Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 122 (local definition). An inaccessible cardinal is an uncountable regular
cardinal `κ` such that `2 ^ μ < κ` for every cardinal `μ < κ`. Uncountability is `ℵ₀ < κ`, and
regularity is the glossary's `IsRegularCardinal`. -/
def IsInaccessibleCardinal (κ : Cardinal.{u}) : Prop :=
  Cardinal.aleph0 < κ ∧ IsRegularCardinal κ ∧ ∀ μ : Cardinal.{u}, μ < κ → (2 : Cardinal.{u}) ^ μ < κ

/-- Halbeisen, Related Result 122. Every inaccessible cardinal is a regular limit cardinal. The book
derives this from Cantor's theorem (Theorem 3.18); the glossary's `IsLimitCardinal` is the notion of
limit cardinal used. Recorded as a claim, not proved. -/
def RelatedResult.inaccessible_regular_limit : Prop :=
  ∀ κ : Cardinal.{u}, IsInaccessibleCardinal κ → IsRegularCardinal κ ∧ IsLimitCardinal κ

end Halbeisen
