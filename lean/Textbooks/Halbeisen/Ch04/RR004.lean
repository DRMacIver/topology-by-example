/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 4: colourings of the Euclidean plane

This file records the two claims of the Related Result. The first is Erdős's colouring of the plane with
countably many colours, in which two distinct points at rational distance receive different colours. The
second is Komjáth's strengthening: a colouring with countably many colours such that, for every rigid motion
of the plane, each colour occurs exactly once on the image of a fixed copy `Q` of the rationals. The plane is
`EuclideanSpace ℝ (Fin 2)`, a colouring with countably many colours is a function into a countable type, and
rigid motions are taken to be the isometries `EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2)`. Allowing
reflections changes nothing: the reflection in the horizontal axis fixes `Q` pointwise, so every isometry sends `Q`
onto the same set as some orientation-preserving one. In the
first claim the two points are required to be distinct: the degenerate case `p = q` (a point and itself have
the same colour, and `0` is rational) is excluded by the obvious hypothesis. In the second claim the colours
are those the colouring uses, so the range of the colouring is the set of colours that must each occur. The
Related Result cites both claims without proof.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 4. The copy `Q` of the rational numbers in the plane: the points `(q, 0)` for
rational `q`, on the horizontal axis. -/
def rationalAxis : Set (EuclideanSpace ℝ (Fin 2)) :=
  Set.range fun q : ℚ => !₂[(q : ℝ), 0]

/-- Halbeisen, Related Result 4 (Erdős). Some map `c` from the plane to a countable type separates every
pair of distinct points whose distance is a rational number: such points never share a value of `c`. -/
def RelatedResult.erdos_rational_distance_colouring : Prop :=
  ∃ (κ : Type) (_ : Countable κ) (c : EuclideanSpace ℝ (Fin 2) → κ),
    ∀ p q : EuclideanSpace ℝ (Fin 2), p ≠ q → (∃ r : ℚ, dist p q = (r : ℝ)) → c p ≠ c q

/-- Halbeisen, Related Result 4 (Komjáth). Some map `c` from the plane to a countable type has the
following property: whatever isometry `σ` of the plane is applied to the rational points `Q` of the
horizontal axis (`rationalAxis`), each value taken by `c` is taken at exactly one point of `σ[Q]`. -/
def RelatedResult.komjath_rigid_motion_copy : Prop :=
  ∃ (κ : Type) (_ : Countable κ) (c : EuclideanSpace ℝ (Fin 2) → κ),
    ∀ σ : EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2),
      ∀ k ∈ Set.range c, ∃! p : EuclideanSpace ℝ (Fin 2), p ∈ (⇑σ) '' rationalAxis ∧ c p = k

end Halbeisen
