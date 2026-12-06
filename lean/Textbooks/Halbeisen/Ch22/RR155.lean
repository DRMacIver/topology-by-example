/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 155: Random forcing

This file records the claims of the Related Result that introduces random forcing, a forcing notion related to
Cohen forcing. Its conditions are the closed subsets of the real line with positive Lebesgue measure, ordered by
reverse inclusion (see below). The notion is not in the glossary, so the poset is a local definition,
`RandomForcing`, a subtype of `Set ℝ` carrying the preorder given by reverse inclusion. Lebesgue measure is
Mathlib's `MeasureTheory.volume`, and closedness is Mathlib's `IsClosed`.

The Related Result has two parts. The first, that the conditions and their order are as described, is stated
as `Halbeisen.RelatedResult.random_forcing_conditions` and `Halbeisen.RelatedResult.random_forcing_order`. The
second, that the intersection of a generic filter is a random real, is defined in terms of genericity over a
model of set theory, which this formalization does not model. It is recorded as a deferred part and not stated.
The remark that the forcing is closely related to Cohen forcing is informal and is not stated either.

The book's sentence orders two conditions by `A ≤ B` exactly when `A ⊆ B`. Under the forcing convention of
Chapter 14, where `p ≤ q` means that `q` is the stronger condition, that literal order makes the larger closed
set the stronger condition: the whole real line is then a strongest condition, every two conditions are
compatible, and the intersection of a generic filter is empty, so no random real arises. The book's statement
omits the reversal of the order; we assume the usual order of random forcing, in which the smaller closed set is
the stronger condition, so that `A ≤ B` holds exactly when `B ⊆ A`. This is the order used for Related Result 156.

Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 155. The conditions of random forcing: closed subsets of the reals of positive
Lebesgue measure. The order is reverse inclusion, given by the preorder instance below. new. -/
def RandomForcing : Type :=
  {A : Set ℝ // IsClosed A ∧ 0 < MeasureTheory.volume A}

-- LOCAL DEF
/-- Halbeisen, Related Result 155. The order of random forcing, in the convention of Chapter 14 where `p ≤ q`
says that `q` is the stronger condition: `p ≤ q` exactly when `q` is contained in `p`. The book writes the order
the other way round; see the module docstring. new. -/
instance : Preorder RandomForcing where
  le p q := q.1 ⊆ p.1
  le_refl p := Set.Subset.refl p.1
  le_trans _ _ _ h₁ h₂ := Set.Subset.trans h₂ h₁

/-- Halbeisen, Related Result 155. The conditions of random forcing are exactly the closed subsets of the reals
that have positive Lebesgue measure. -/
def RelatedResult.random_forcing_conditions : Prop :=
  ∀ A : Set ℝ, (∃ p : RandomForcing, p.1 = A) ↔ (IsClosed A ∧ 0 < MeasureTheory.volume A)

/-- Halbeisen, Related Result 155. For random forcing conditions `A` and `B`, `A ≤ B` (`B` is stronger than `A`)
holds exactly when `B` is contained in `A`. The book writes `A ⊆ B` here; see the module docstring. -/
def RelatedResult.random_forcing_order : Prop :=
  ∀ A B : RandomForcing, A ≤ B ↔ B.1 ⊆ A.1

end Halbeisen
