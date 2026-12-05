/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen, Related Result 47: smaller by finite decomposition for intervals and discs

This file records the claims of the Related Result on von Neumann's comparison of sets by finite decomposition.
The comparison is not in the glossary, and only this item uses it, so both notions are local definitions here:
`MetricallySmaller A B` asks for a bijection from `B` onto `A` that strictly shrinks the distance between any two
distinct points of `B`, and `SmallerByFiniteDecomposition A B` asks for a common number `n` of pieces, with each
piece of `A` metrically smaller than the piece of `B` with the same index. Pieces may be empty, as partitions of
sets usually allow. The two claims are von Neumann's theorem for intervals of the real line and Sierpiński's
two-dimensional analogue for discs, both stated for distinct sets, as the book's phrase "every other" requires.

Two degenerate cases are excluded by hypothesis, which the book leaves implicit. For a point or the empty set the
literal claim is false: a one-point set cannot be smaller by finite decomposition than an interval with more than
one point, and the empty set cannot be smaller than any nonempty set. So intervals are required to contain at
least two points, and discs to have positive radius.

Two readings are fixed by the statement, each recorded as a difference from the literal text. First, the claim
about intervals is restricted to bounded intervals. Read with unbounded intervals it is false: if the whole line or
a ray were smaller by finite decomposition than a bounded interval, each of its pieces would have diameter at most
the diameter of the corresponding piece of that bounded interval, so finitely many pieces could not cover it.
Second, the book's word "disc" is not qualified, so the claim about discs covers both open
and closed discs, with each disc given by its centre and a positive radius. Both claims are cited results of the
book, not proved here, and nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 47 (local notion). In a metric space, a set `A` is metrically smaller than a set
`B` when some bijection from `B` onto `A` strictly decreases the distance between any two distinct points of `B`. -/
def MetricallySmaller {X : Type u} [MetricSpace X] (A B : Set X) : Prop :=
  ∃ f : B → A, Function.Bijective f ∧
    ∀ x y : B, x ≠ y → dist (f x : X) (f y : X) < dist (x : X) (y : X)

-- LOCAL DEF
/-- Halbeisen, Related Result 47 (local notion). A set `A` is smaller than a set `B` by finite decomposition when
there is a positive number `n` and partitions of both sets into `n` pieces, indexed by `Fin n`, such that the
piece of `A` with each index is metrically smaller than the piece of `B` with the same index. -/
def SmallerByFiniteDecomposition {X : Type u} [MetricSpace X] (A B : Set X) : Prop :=
  ∃ n : ℕ, 0 < n ∧ ∃ A' B' : Fin n → Set X,
    Pairwise (Function.onFun Disjoint A') ∧ (⋃ i, A' i) = A ∧
    Pairwise (Function.onFun Disjoint B') ∧ (⋃ i, B' i) = B ∧
    ∀ i, MetricallySmaller (A' i) (B' i)

/-- Halbeisen, Related Result 47, von Neumann's result for the real line. Any two distinct bounded intervals of the
real line, each containing at least two points, are such that the first is smaller by finite decomposition than
the second. The hypotheses that each interval has two points and is bounded are added (see the module docstring:
the boundedness is a difference from the literal text, which is false for unbounded intervals). -/
def RelatedResult.interval_smaller_by_finite_decomposition : Prop :=
  ∀ I J : Set ℝ, I.OrdConnected → J.OrdConnected → I.Nontrivial → J.Nontrivial →
    Bornology.IsBounded I → Bornology.IsBounded J → I ≠ J →
    SmallerByFiniteDecomposition I J

/-- Halbeisen, Related Result 47, Sierpiński's analogue in the Euclidean plane. Any two distinct discs of positive
radius, each open or closed, are such that the first is smaller by finite decomposition than the second. The
positivity of the radii is added for the degenerate cases (see the module docstring). -/
def RelatedResult.disc_smaller_by_finite_decomposition : Prop :=
  ∀ D D' : Set (EuclideanSpace ℝ (Fin 2)),
    (∃ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r ∧
      (D = Metric.closedBall c r ∨ D = Metric.ball c r)) →
    (∃ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r ∧
      (D' = Metric.closedBall c r ∨ D' = Metric.ball c r)) →
    D ≠ D' → SmallerByFiniteDecomposition D D'

end Halbeisen
