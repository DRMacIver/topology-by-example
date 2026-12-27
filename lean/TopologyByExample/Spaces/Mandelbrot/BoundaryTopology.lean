/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.BoundaryCircle
public import TopologyByExample.Theorems.PlaneTopology.PlaneDendrites
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractSemilocal
public import TopologyByExample.Theorems.CompleteMetricArcs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Spaces.Mandelbrot.Components
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# Arcs and small loops on the Mandelbrot boundary

The boundary is locally arc connected. Infinitely many bounded holes
prevent semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

namespace MandelbrotBoundary

/-- Infinitely many bounded complementary domains obstruct
local contractibility of the boundary. -/
theorem not_localContractible : ¬LocalHomotopy.LocalContractible MandelbrotBoundary := by
  have := MandelbrotInterior.infinite_connectedComponents
  exact not_localContractible_frontier_of_infinite_connectedComponents_interior
    isCompact_mandelbrotSet.isBounded

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- The Mandelbrot boundary is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace MandelbrotBoundary :=
  locallyPathConnectedSpace_frontier_of_isPreconnected_compl isCompact_mandelbrotSet
    isConnected_mandelbrotSet.isPreconnected isConnected_compl_mandelbrotSet.isPreconnected

/-- The Mandelbrot boundary is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  infer_instance

/-- Distinct boundary points can be joined by an arc in the boundary. -/
theorem arcConnectedSpace : ArcConnectedSpace MandelbrotBoundary := by
  have := compactSpace
  have := connectedSpace
  have := locallyConnectedSpace
  exact arcConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Such arcs exist locally as well. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace MandelbrotBoundary := by
  have := compactSpace
  have := locallyConnectedSpace
  exact locallyArcConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Some boundary point admits essential loops in every neighbourhood. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple MandelbrotBoundary := by
  have := locallyPathConnectedSpace
  have := MandelbrotInterior.infinite_connectedComponents
  exact not_semiSimple_frontier_of_infinite_connectedComponents_interior
    isCompact_mandelbrotSet.isBounded

/-- Semilocal contractibility also fails. -/
theorem not_semiContractible : ¬LocalHomotopy.SemiContractible MandelbrotBoundary := by
  have := locallyConnectedSpace
  have := MandelbrotInterior.infinite_connectedComponents
  exact not_semiContractible_frontier_of_infinite_connectedComponents_interior
    isCompact_mandelbrotSet.isBounded

end MandelbrotBoundary

end TopologyByExample
