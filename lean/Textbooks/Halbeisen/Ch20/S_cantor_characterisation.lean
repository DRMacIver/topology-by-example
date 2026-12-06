/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.cantor_characterisation: the real line as the unique dense, unbounded, complete, separable order

The item is a cited, unproved claim (the book gives no proof and treats it as standard): the real line,
with its usual order, is dense, unbounded, complete and separable, and every linear order with these four
properties is order-isomorphic to it. The Lean statement is the conjunction of the two parts, given as the
single proposition `Halbeisen.Cited.cantor_characterisation`, using the glossary notions
`IsUnboundedLinOrder`, `IsCompleteLinOrder` and `IsSeparableLinOrder`, Mathlib's `DenselyOrdered` for
density, and an order isomorphism `≃o` for "isomorphic". The statement is a claim of ZFC; no further
set-theoretic hypothesis is needed.

Degenerate-case hypothesis (S3): the empty linear order has all four properties vacuously and is not
isomorphic to `ℝ`, so the literal uniqueness claim is false for it. As for the glossary's Suslin's Problem,
the claim is read for non-empty linear orders, and the hypothesis `Nonempty P` is added to the uniqueness
part. The book does not mention this case.

The statement is universe-polymorphic in the universe `u` of the linear orders.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.S.cantor_characterisation (cited, not proved in the book). The real line is dense,
unbounded, complete and separable, and every non-empty linear order with these four properties is
order-isomorphic to the real line. The book states this as well known and gives no proof; the
non-emptiness hypothesis is the degenerate-case addition described in the module docstring. -/
def Cited.cantor_characterisation : Prop :=
  (DenselyOrdered ℝ ∧ IsUnboundedLinOrder ℝ ∧ IsCompleteLinOrder ℝ ∧ IsSeparableLinOrder ℝ) ∧
    ∀ (P : Type u) [LinearOrder P], Nonempty P → DenselyOrdered P → IsUnboundedLinOrder P →
      IsCompleteLinOrder P → IsSeparableLinOrder P → Nonempty (P ≃o ℝ)

end Halbeisen
