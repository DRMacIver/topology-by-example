/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Connected
public import Mathlib.Topology.DerivedSet
import TopologyByExample.Theorems.PlaneTopology.FrontierCover
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# The boundary of the Mandelbrot set

The parameter set and its exterior are connected. Unicoherence of
the plane gives a connected frontier. Its two real extremities are
distinct, so it has no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- The Mandelbrot boundary is a continuum. -/
theorem isConnected_frontier_mandelbrotSet : IsConnected (frontier mandelbrotSet) :=
  ⟨nonempty_coe_sort.mp MandelbrotBoundary.nonempty,
    isPreconnected_frontier_of_isPreconnected_compl isCompact_mandelbrotSet
      isConnected_mandelbrotSet.isPreconnected isConnected_compl_mandelbrotSet.isPreconnected⟩

/-- The Mandelbrot boundary is connected with its subspace topology. -/
theorem MandelbrotBoundary.connectedSpace : ConnectedSpace MandelbrotBoundary :=
  isConnected_iff_connectedSpace.mp isConnected_frontier_mandelbrotSet

/-- The boundary is closed and has no isolated parameters. -/
theorem perfect_frontier_mandelbrotSet : Perfect (frontier mandelbrotSet) :=
  ⟨isClosed_frontier, isConnected_frontier_mandelbrotSet.isPreconnected.preperfect_of_nontrivial
    (nontrivial_coe_sort.mp MandelbrotBoundary.nontrivial)⟩

end TopologyByExample
