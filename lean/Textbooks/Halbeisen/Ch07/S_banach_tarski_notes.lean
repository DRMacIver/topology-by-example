/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.banach_tarski_notes: the Banach–Tarski equidecomposability results

The notes record a result of Banach and Tarski from 1924, which the book cites without proof: any two
bounded subsets of Euclidean space of dimension three or more, each having interior points, are
equidecomposable. The book also draws the corollary for the unit ball `B₁` and a figure `B₁ ⊔ B₁` made of
two disjoint copies of it.

The general claim is `Cited.banach_tarski_bounded_equidecomposable`, with boundedness given by
`Bornology.IsBounded`, interior points by `(interior A).Nonempty`, and equidecomposability by the glossary's
`Equidecomposable` on `EuclideanSpace ℝ (Fin d)`. The corollary is `Cited.banach_tarski_ball_two_copies`,
stated in `ℝ³` (the glossary's `R3`) with the closed unit ball as `B₁`. The figure `B₁ ⊔ B₁` is not
exhibited by the book, only described as two disjoint copies of `B₁`, so the corollary is stated for every
set `D` satisfying `IsTwoDisjointCopies`; see the reading choice recorded for this item. Both claims are
cited, so each is a `Prop`-valued definition rather than a theorem. No degenerate case is excluded, no
hypothesis is added beyond those the book states, and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.banach_tarski_notes (cited, not proved in the book). For every dimension `d ≥ 3`, any two
bounded subsets of `ℝ^d` that each have interior points are equidecomposable. -/
def Cited.banach_tarski_bounded_equidecomposable : Prop :=
  ∀ d : ℕ, 3 ≤ d → ∀ A A' : Set (EuclideanSpace ℝ (Fin d)),
    Bornology.IsBounded A → Bornology.IsBounded A' →
      (interior A).Nonempty → (interior A').Nonempty → Equidecomposable A A'

/-- Halbeisen 7.S.banach_tarski_notes (cited, not proved in the book). In `ℝ³`, the closed unit ball `B₁` is
equidecomposable with every set `D` that is two disjoint congruent copies of `B₁`. This is the special case
`A = B₁`, `A' = B₁ ⊔ B₁` of the general claim, with `B₁ ⊔ B₁` read as any such `D`. -/
def Cited.banach_tarski_ball_two_copies : Prop :=
  ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
    Equidecomposable (Metric.closedBall (0 : R3) 1) D

end Halbeisen
