/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen, Related Result 49: squaring the disc

This file translates the claims of Related Result 49 of Chapter 7. The first claim is that no two
unit discs can be made from one unit disc by congruences, the planar counterpart of the doubling of
the ball. The glossary's `IsTwoDisjointCopies` and `Equidecomposable` express it, with the unit disc
as the closed ball of radius one in the plane. The second claim is Laczkovich's theorem: every disc is
equidecomposable with a square of the same area, using translations only. The glossary has no
translation-only notion, so `EquidecomposableByTranslations` is a local definition here, with the
pieces of one figure moved onto the pieces of the other by translations. A square is a figure
congruent to a closed axis-parallel square `squareOfSide s` of side `s > 0`; this is local too.

The remarks on the method of the cited construction (its reliance on choice, and the rough count of
its pieces) are not mathematical claims about the statement, so they are recorded as deferred and not
formalised. The first claim leans on the earlier Related Result 48, which concerns the same
non-equidecomposability of a disc and two discs; here it is restated in the form used by the book.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Two figures of `ℝ^d` are equidecomposable by translations when each is cut into finitely many
pieces, pairwise disjoint on each side, and the pieces of the first are translates of the corresponding
pieces of the second. Local to Related Result 49; the glossary's `Equidecomposable` allows rotations as
well. -/
def EquidecomposableByTranslations {d : ℕ} (A A' : Set (EuclideanSpace ℝ (Fin d))) : Prop :=
  ∃ n : ℕ, 0 < n ∧ ∃ P P' : Fin n → Set (EuclideanSpace ℝ (Fin d)),
    ∃ v : Fin n → EuclideanSpace ℝ (Fin d),
      Pairwise (fun i j => Disjoint (P i) (P j)) ∧ (⋃ i, P i) = A ∧
      Pairwise (fun i j => Disjoint (P' i) (P' j)) ∧ (⋃ i, P' i) = A' ∧
      ∀ i, P' i = (fun x => x + v i) '' P i

-- LOCAL DEF
/-- The closed axis-parallel square of side `s` in the plane, with corner at the origin. Local to
Related Result 49; a square of side `s` is any figure congruent to it. -/
def squareOfSide (s : ℝ) : Set (EuclideanSpace ℝ (Fin 2)) :=
  {x | ∀ i : Fin 2, 0 ≤ (WithLp.ofLp x) i ∧ (WithLp.ofLp x) i ≤ s}

/-- Halbeisen, Related Result 49, first claim. No two unit discs can be made from one unit disc: the
closed unit disc `D₁` of the plane is not equidecomposable with any figure that is the union of two
disjoint copies of `D₁`. This is the book's remark that there is no planar analogue of Robinson's
decomposition, stated in the form the book uses. Stated, not proved. -/
def RelatedResult.no_two_unit_discs_from_one_unit_disc : Prop :=
  ¬ ∃ D : Set (EuclideanSpace ℝ (Fin 2)),
    IsTwoDisjointCopies (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D ∧
      Equidecomposable (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D

/-- Halbeisen, Related Result 49, second claim (Laczkovich). Every disc, here a closed disc of positive
radius, is equidecomposable by translations with some square of the same area, that is, a figure
congruent to a square of positive side whose Lebesgue measure equals that of the disc. The book's
construction is not formalised. Stated, not proved. -/
def RelatedResult.disc_equidecomposable_by_translations_with_square : Prop :=
  ∀ (c : EuclideanSpace ℝ (Fin 2)) (r : ℝ), 0 < r →
    ∃ Q : Set (EuclideanSpace ℝ (Fin 2)),
      (∃ s : ℝ, 0 < s ∧ IsCongruent Q (squareOfSide s)) ∧
        MeasureTheory.volume Q = MeasureTheory.volume (Metric.closedBall c r) ∧
        EquidecomposableByTranslations (Metric.closedBall c r) Q

end Halbeisen
