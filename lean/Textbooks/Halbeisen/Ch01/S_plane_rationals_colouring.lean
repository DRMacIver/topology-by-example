/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.plane_rationals_colouring: a colouring of the plane without monochromatic copies of the rationals

The item asserts, as an example of an anti-Ramsey phenomenon, that the Euclidean plane admits a colouring
with countably many colours in which two distinct points of any copy of the rationals receive different
colours. The book gives no proof and points to a related result in its Chapter 4, so the claim is
formalized as a cited proposition, `Halbeisen.Cited.plane_rationals_colouring`, and not as a theorem.
Colours are taken to be natural numbers, which is equivalent to countably many colours. Copies of the
rationals are the glossary's `IsCopyOfRationals`, the images of the rational points of the horizontal
axis under isometries of the plane.

Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.plane_rationals_colouring (cited, not proved in the book). There is a colouring of the
Euclidean plane with countably many colours (natural numbers here) such that any two distinct points of a
copy of the rationals receive different colours. -/
def Cited.plane_rationals_colouring : Prop :=
  ∃ c : EuclideanSpace ℝ (Fin 2) → ℕ, ∀ A : Set (EuclideanSpace ℝ (Fin 2)), IsCopyOfRationals A →
    ∀ x ∈ A, ∀ y ∈ A, x ≠ y → c x ≠ c y

end Halbeisen
