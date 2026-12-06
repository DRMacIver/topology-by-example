/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.transfinite_set_injection: transfinite sets contain a copy of the naturals

The item is a remark in the main text: every transfinite set admits a one-to-one embedding of the
naturals. The natural numbers are `ℕ`, and an injection into `A` is a function `f : ℕ → α` that
maps every natural number into `A` and takes distinct values on distinct arguments. The statement
uses the glossary's notion `IsTransfiniteSet`, which is the book's notion of a set whose cardinality
is `ℵ₀ ≤ 𝔪`.

The item is classed as obvious and carries no deferred parts, so the statement is formalized in
full. The book's remark is a ZF argument. In the choice-based setting of the glossary the proof passes
through the glossary's bridge `isTransfiniteSet_iff_not_finite`, which makes `A` an infinite set,
and then takes the canonical embedding of the naturals into an infinite set.

No degenerate-case hypothesis is added. The statement is about an arbitrary set `A` of any type in
universe `u`, so it is universe-polymorphic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.transfinite_set_injection. For every transfinite set `A` there is an injection
from the natural numbers into `A`. -/
theorem exists_nat_injection_of_isTransfiniteSet {α : Type u} (A : Set α)
    (hA : IsTransfiniteSet A) :
    ∃ f : ℕ → α, Set.MapsTo f Set.univ A ∧ Function.Injective f := by
  have h : A.Infinite := (isTransfiniteSet_iff_not_finite A).mp hA
  refine ⟨fun n => (Set.Infinite.natEmbedding A h n : α), ?_, ?_⟩
  · intro n _
    exact (Set.Infinite.natEmbedding A h n).2
  · intro m n hmn
    exact (Set.Infinite.natEmbedding A h).injective (Subtype.ext hmn)

end Halbeisen
