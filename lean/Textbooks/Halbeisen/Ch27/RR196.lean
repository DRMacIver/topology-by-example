/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen, Related Result 196: Laver forcing and Borel's conjecture

This file records the claims that the Related Result makes about strong measure zero sets of reals and
Borel's conjecture. The two notions are defined here, since the chapter glossary does not contain them and
only this Related Result uses them. A set of reals has strong measure zero when, for every sequence of
positive reals, the set can be covered by a sequence of intervals whose n-th member has Lebesgue measure at
most the n-th term of that sequence. Borel's conjecture says that no uncountable set has strong measure
zero. We read "interval" as any convex subset of the reals (open, closed, half-open, bounded or degenerate),
expressed as `Set.OrdConnected`; any convex set of finite measure is measurable, so the measure of each
interval is given by `MeasureTheory.volume`. The bound on the measure is stated in `ENNReal`, using
`ENNReal.ofReal` of the positive real term.

The main claim is the implication from the equality of the bounding number with the first uncountable
cardinal to the failure of Borel's conjecture. It is stated about the glossary object `boundingNumber`
(Halbeisen 9.D.bounding_number) and `Cardinal.aleph 1`.

The Related Result also says that Laver's model satisfies Borel's conjecture together with the continuum
being `ℵ₂`. That is a consistency claim about a model built by an iteration of Laver forcing, which is
outside this formalization, so it is recorded as a deferred part and not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 196 (strong measure zero). `IsStrongMeasureZero X` holds when, for every
sequence `ε` of positive reals, there is a sequence `I` of intervals (convex sets of reals) such that each
`I n` has Lebesgue measure at most `ε n`, and `X` is covered by the union of the `I n`. -/
def IsStrongMeasureZero (X : Set ℝ) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) →
    ∃ I : ℕ → Set ℝ, (∀ n, (I n).OrdConnected) ∧
      (∀ n, MeasureTheory.volume (I n) ≤ ENNReal.ofReal (ε n)) ∧ X ⊆ ⋃ n, I n

-- LOCAL DEF
/-- Halbeisen, Related Result 196 (Borel's conjecture). Borel's conjecture holds when there is no
uncountable set of reals with strong measure zero. -/
def BorelConjecture : Prop :=
  ¬ ∃ X : Set ℝ, IsStrongMeasureZero X ∧ ¬ X.Countable

/-- Halbeisen, Related Result 196. If the bounding number `𝔟` is `ℵ₁`, then Borel's conjecture fails. -/
def RelatedResult.boundingNumber_aleph_one_refutes_borel_conjecture : Prop :=
  boundingNumber = Cardinal.aleph 1 → ¬ BorelConjecture

end Halbeisen
