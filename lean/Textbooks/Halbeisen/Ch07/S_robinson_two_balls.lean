/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.robinson_two_balls: the solid ball is equidecomposable with two balls

The item states that the solid unit ball `B₁` in three-dimensional space can be cut into five pieces that
rearrange into two disjoint congruent copies of the ball. The Lean statement uses the glossary's
`EquidecomposableWith` (equidecomposability with at most five pieces, the pieces indexed by `Fin 5`) and
`IsTwoDisjointCopies` (a set that is the union of two disjoint sets, each congruent to the ball). The ball is
`Metric.closedBall 0 1` in `R3`, as fixed by the glossary's conventions.

The statement is universal over the figure `D` of two disjoint copies: the book names the copies only through
its notation `B₁ ⊔ B₁`, and the claim is that every such figure is reached from the ball with five pieces. The
existence of some such figure is the weaker reading and follows from the universal form once a pair of disjoint
copies is exhibited. The proof of the item is the book's construction of the five parts of the ball (given in
the book, not formalized here); the item's proof is not restated in Lean, and proofs are a later stage.

The item has no deferred parts. No degenerate-case hypothesis is needed, and no labelling of the Cayley graph is
involved, so the lightface convention of the labelled Cayley graph does not arise. No Cited, Related Result or
Unproved proposition is used by the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.robinson_two_balls. The solid unit ball in `ℝ³` is equidecomposable with at most five
pieces to any figure consisting of two disjoint copies of itself. -/
theorem robinson_two_balls :
    ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
      EquidecomposableWith 5 (Metric.closedBall (0 : R3) 1) D := by
  sorry

end Halbeisen
