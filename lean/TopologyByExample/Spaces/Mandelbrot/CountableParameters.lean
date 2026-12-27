/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaDiscontinuities
public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczAccumulation
public import TopologyByExample.Theorems.CountablePerfectClosure
import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultiplierFibres

/-!
# Three copies of the rationals on the Mandelbrot boundary

Each countable subset of the parameter plane whose closure is
the entire Mandelbrot boundary has the topology of the rationals.
We apply this to parabolic and strictly preperiodic parameters,
including the subclass whose critical point reaches a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A countable dense subset of the Mandelbrot boundary is
homeomorphic to the rationals. -/
theorem nonempty_homeomorph_rat_of_closure_frontier {S : Set ℂ} (hc : S.Countable)
    (he : closure S = frontier mandelbrotSet) : Nonempty (S ≃ₜ ℚ) := by
  have hn : S.Nonempty := closure_nonempty_iff.mp
    (he.symm ▸ isConnected_frontier_mandelbrotSet.nonempty)
  exact nonempty_homeomorph_rat_of_perfect_closure hn hc
    (he.symm ▸ perfect_frontier_mandelbrotSet)

/-- The parameters with strictly preperiodic critical point form a
copy of the rationals. -/
theorem homeomorph_rat_quadraticMisiurewiczSet : Nonempty (quadraticMisiurewiczSet ≃ₜ ℚ) :=
  nonempty_homeomorph_rat_of_closure_frontier countable_quadraticMisiurewiczSet
    closure_quadraticMisiurewiczSet

/-- Even keeping only nonzero parameters at which zero lands on a
fixed point gives a copy of the rationals. -/
theorem homeomorph_rat_quadraticFixedLanding : Nonempty (quadraticFixedLanding ≃ₜ ℚ) :=
  nonempty_homeomorph_rat_of_closure_frontier
    (countable_quadraticMisiurewiczSet.mono quadraticFixedLanding_subset_misiurewicz)
    closure_quadraticFixedLanding

/-- The parabolic parameter locus has the topology of the rationals. -/
theorem homeomorph_rat_quadraticParabolicSet : Nonempty (quadraticParabolicSet ≃ₜ ℚ) :=
  nonempty_homeomorph_rat_of_closure_frontier countable_quadraticParabolicSet
    closure_quadraticParabolicSet

end TopologyByExample
