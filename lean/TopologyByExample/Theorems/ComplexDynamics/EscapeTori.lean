/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeTriangleSections
public import TopologyByExample.Theorems.ComplexDynamics.EscapeLoops
public import TopologyByExample.Theorems.IndependentHomology
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# Independent tori in the quadratic escape locus

On each torus record the relative winding of the consecutive sum and the phase
of the consecutive difference. For every other torus the first coordinate contracts.
The resulting map factors up to homotopy through a circle, so it kills second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

/-- Two phases read from the orbit triangle at time `n`. -/
def escapeTorus (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), Circle × Circle) :=
  (escapeWinding n).prodMk (escapeDirection n)

/-- A two-parameter family with prescribed phases. -/
def escapeTorusSection (n : ℕ) : C(Circle × Circle, ↥(quadraticFilledJuliaGraphᶜ)) :=
  (escapeTriangleSection n).comp
    (TwoPunctures.windingSection.prodMap (ContinuousMap.id Circle))

/-- This is an actual torus retract at each time. -/
theorem leftInverse_escapeTorus (n : ℕ) : LeftInverse (escapeTorus n) (escapeTorusSection n) := by
  intro t
  let w := (TwoPunctures.windingSection t.1, t.2)
  have he := leftInverse_escapeTriangle n w
  change (TwoPunctures.winding (escapeTriangle n (escapeTriangleSection n w)).1,
    (escapeTriangle n (escapeTriangleSection n w)).2) = t
  rw [he]
  exact Prod.ext (TwoPunctures.leftInverse_winding t.1) rfl

/-- At different times the relative winding is trivial on the torus. -/
theorem escapeWinding_nullhomotopic_on_torus (i j : ℕ) (h : i ≠ j) :
    ((escapeWinding i).comp (escapeTorusSection j)).Nullhomotopic := by
  refine ⟨_, circle_homotopic_const_of_re_pos _ fun x ↦ ?_⟩
  exact TwoPunctures.winding_re_pos_of_large (escapeTriangleSection_large h _)

/-- A countable direct sum of copies of the coefficient ring splits off
from the second homology of the escaping pairs. -/
theorem split_second_homology_escape (R : Type) [CommRing R] :
    ∃ u : (ℕ →₀ R) →ₗ[R] SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 2,
    ∃ v : SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 2 →ₗ[R] (ℕ →₀ R),
      LeftInverse v u :=
  IndependentHomology.split_prod R escapeWinding escapeDirection escapeTorusSection
    leftInverse_escapeTorus escapeWinding_nullhomotopic_on_torus
    eventually_escapeWinding_nullhomotopic ((singularHomologyCircleEquiv R).2.2 2 le_rfl)
    (singularHomologyTorusEquiv R).2.2.1

/-- The second homology group also fails finite generation over every
nonzero commutative ring. -/
theorem not_finite_second_homology_escape (R : Type) [CommRing R] [Nontrivial R] :
    ¬ Module.Finite R (SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 2) := by
  obtain ⟨_, v, h⟩ := split_second_homology_escape R
  intro hf
  have hm := Module.Finite.of_surjective v h.surjective
  have : Finite ℕ := (Module.finite_finsupp_self_iff.mp hm).resolve_left (not_subsingleton R)
  exact not_finite ℕ

end TopologyByExample
