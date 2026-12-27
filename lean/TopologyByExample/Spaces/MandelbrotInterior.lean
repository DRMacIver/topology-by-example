/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Components
import TopologyByExample.Theorems.PlaneTopology.FullPlaneDomains
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# The interior of the Mandelbrot set

The complement of the interior is the closure of the connected
exterior. Thus each component of the interior is a copy of the plane,
and the components are distinguished in infinitely many cases by
the periods of their critical cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

namespace MandelbrotInterior

/-- Each interior component is a plane. This description holds even for
a component without a periodic critical point. -/
theorem homeomorph_component (x : MandelbrotInterior) :
    Nonempty (connectedComponent x ≃ₜ ℂ) :=
  component_homeomorph_complex_of_open_full isOpen_interior
    (filledHull_interior_eq_of_isPreconnected_compl isCompact_mandelbrotSet.isBounded
      isConnected_compl_mandelbrotSet.isPreconnected).subset x

/-- The interior is a countably infinite disjoint union of planes. -/
theorem homeomorph_nat_prod_complex : Nonempty (MandelbrotInterior ≃ₜ ℕ × ℂ) := by
  have := infinite_connectedComponents
  exact homeomorph_nat_prod_complex_of_isPreconnected_compl isCompact_mandelbrotSet.isBounded
    isConnected_compl_mandelbrotSet.isPreconnected

/-- The interior is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace MandelbrotInterior :=
  isOpen_interior.locallyPathConnectedSpace

/-- The interior is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace MandelbrotInterior :=
  isOpen_interior.locallyConnectedSpace

end MandelbrotInterior

end TopologyByExample
