/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MandelbrotAccumulation
import TopologyByExample.Theorems.PlaneTopology.DenseFrontiers

/-!
# Density from the boundaries of attracting components

The Mandelbrot set is the closure of its interior. It therefore
suffices to check density on the boundary of each interior
component separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- Approximation along the individual component boundaries suffices
for approximation throughout the Mandelbrot boundary. -/
theorem frontier_mandelbrotSet_subset_closure_of_dense_components {S : Set ℂ}
    (hs : ∀ c ∈ interior mandelbrotSet, let U := connectedComponentIn (interior mandelbrotSet) c
      Dense {a : frontier U | a.val ∈ S}) :
    frontier mandelbrotSet ⊆ closure S := by
  have h : frontier mandelbrotSet ⊆ frontier (interior mandelbrotSet) :=
    (congrArg frontier closure_interior_mandelbrotSet).ge.trans frontier_closure_subset
  refine h.trans (frontier_subset_closure_of_component_frontiers fun c hc y hy ↦ ?_)
  refine closure_mono ?_ (closure_subtype.mp (hs c hc ⟨y, hy⟩))
  rintro _ ⟨a, ha, rfl⟩
  exact ha

end TopologyByExample
