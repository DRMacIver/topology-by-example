/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen, Related Result 48: limits of decomposability

This file records the claims of the Related Result on the limits of decomposability in the plane. It has three
claims, each stated as a proposition with no proof: the existence of a finitely additive, congruence-invariant
measure on all subsets of the plane that extends Lebesgue measure; the consequence that equidecomposable
Lebesgue measurable plane figures have equal area; and the consequence that the closed unit disc is not
equidecomposable with two disjoint congruent copies of itself. The plane is `EuclideanSpace ℝ (Fin 2)`, and
the measure takes values in `ENNReal`, so that it may be infinite on unbounded sets. Congruence is the
glossary's notion, which uses rotations and translations only. The Related Result's two remarks about
the Axiom of Choice and about models of set theory are metamathematical and are not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen, Related Result 48. Banach's theorem: there is a finitely additive measure on all subsets of the
plane that agrees with Lebesgue measure on the Lebesgue measurable sets and gives congruent sets equal
measure. Here the measure is a function with values in `ENNReal`. -/
def RelatedResult.banach_congruence_invariant_measure : Prop :=
  ∃ m : Set (EuclideanSpace ℝ (Fin 2)) → ENNReal,
    (∀ A : Set (EuclideanSpace ℝ (Fin 2)), IsLebesgueMeasurable A → m A = MeasureTheory.volume A) ∧
    (∀ A B : Set (EuclideanSpace ℝ (Fin 2)), Disjoint A B → m (A ∪ B) = m A + m B) ∧
    (∀ A B : Set (EuclideanSpace ℝ (Fin 2)), IsCongruent A B → m A = m B)

/-- Halbeisen, Related Result 48. Consequence of the existence of such a measure: if two Lebesgue measurable
plane figures are equidecomposable, then they have the same Lebesgue measure. -/
def RelatedResult.lebesgue_measure_invariant_under_equidecomposition : Prop :=
  ∀ A A' : Set (EuclideanSpace ℝ (Fin 2)), IsLebesgueMeasurable A → IsLebesgueMeasurable A' →
    Equidecomposable A A' → MeasureTheory.volume A = MeasureTheory.volume A'

/-- Halbeisen, Related Result 48. The closed unit disc in the plane is not equidecomposable with any figure
consisting of two disjoint congruent copies of itself. -/
def RelatedResult.unit_disc_not_equidecomposable_with_two_copies : Prop :=
  ∀ D : Set (EuclideanSpace ℝ (Fin 2)),
    IsTwoDisjointCopies (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D →
      ¬ Equidecomposable (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1) D

end Halbeisen
