/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.SmallComponents
public import TopologyByExample.Spaces.Mandelbrot.BoundaryTopology
public import TopologyByExample.Theorems.SmallCircleLoops
import TopologyByExample.Theorems.PlaneTopology.SmallFrontierCircles

/-!
# Essential loops in every neighbourhood of every boundary point

The component boundaries give arbitrarily small circles at each
point of the Mandelbrot boundary. Integer-valued homomorphisms on
the ambient abelianised fundamental group distinguish a family of
loops indexed by all binary sequences inside the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.MandelbrotBoundary

attribute [local instance] dimAtMostOneSpace locallyPathConnectedSpace

/-- Every relative neighbourhood in the Mandelbrot boundary contains
an embedded circle. -/
theorem small_circles (x : MandelbrotBoundary) (U : Set MandelbrotBoundary)
    (hu : U ∈ 𝓝 x) : ¬NoSimpleClosedCurve U := by
  apply not_noSimpleClosedCurve_of_jordan_curves _ U hu
  intro V hv
  obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ :=
    (MandelbrotInterior.infinite_component_closures_near x.property hv).nonempty
  obtain ⟨hj, hs⟩ := MandelbrotInterior.isJordanCurve_frontier_component hy
  exact ⟨_, subset_inter hs (frontier_subset_closure.trans h), hj⟩

/-- Semilocal simple connectivity fails at every point of the
Mandelbrot boundary. -/
theorem small_essential_loops (x : MandelbrotBoundary) {U : Set MandelbrotBoundary}
    (hu : U ∈ 𝓝 x) :
    ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬ p.Homotopic (Path.refl x) :=
  exists_essential_loop_of_small_circles (small_circles x) hu

/-- A neighbourhood of any boundary point carries loops distinguished
by integer-valued homomorphisms on the abelianised fundamental group
of the entire boundary, one loop for each binary sequence. -/
theorem small_separated_loops (x : MandelbrotBoundary) {U : Set MandelbrotBoundary}
    (hu : U ∈ 𝓝 x) :
    ∃ p : (ℕ → Bool) → Path x x, (∀ a t, p a t ∈ U) ∧
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup MandelbrotBoundary x) →*
        Multiplicative ℤ, χ (Group.Abelianization.of (loopClass (p a))) ≠
          χ (Group.Abelianization.of (loopClass (p b))) :=
  exists_integer_separated_loops_in_of_small_circles (small_circles x) hu

end TopologyByExample.MandelbrotBoundary
