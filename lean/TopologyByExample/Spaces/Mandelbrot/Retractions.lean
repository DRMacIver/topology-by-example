/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Connected
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetract
public import TopologyByExample.Theorems.CompactPlaneDimension
public import TopologyByExample.Theorems.CompleteMetricArcs
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# Retractions, extensions and arcs in the Mandelbrot set

The parameter set is a compact continuum with connected complement.
A continuous boundary extension of its exterior chart permits a
retraction of the plane with connected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u

namespace MandelbrotSet

/-- The open quarter disc rules out covering dimension at most one. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MandelbrotSet := by
  intro h
  exact (show (interior mandelbrotSet).Nonempty from
    ⟨_, zero_mem_interior_mandelbrotSet⟩).ne_empty
      ((dimAtMostOneSpace_iff_interior_eq_empty isCompact_mandelbrotSet).mp h)

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- There is a retraction of the plane onto the Mandelbrot set with
connected fibres. -/
theorem exists_monotoneRetraction :
    ∃ r : ℂ → ℂ, IsMonotoneRetraction r mandelbrotSet :=
  exists_monotoneRetraction_of_isPreconnected_compl isCompact_mandelbrotSet
    isConnected_mandelbrotSet isConnected_compl_mandelbrotSet.isPreconnected

/-- Continuous maps into the Mandelbrot set from closed subsets
of normal spaces extend over the whole space. -/
theorem tietzeExtension : TietzeExtension.{u, 0} MandelbrotSet :=
  tietzeExtension_of_isPreconnected_compl isCompact_mandelbrotSet isConnected_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected

/-- The Mandelbrot set is contractible. -/
theorem contractibleSpace : ContractibleSpace MandelbrotSet :=
  contractibleSpace_of_isPreconnected_compl isCompact_mandelbrotSet isConnected_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected

/-- Every continuous self-map of the Mandelbrot set has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty MandelbrotSet :=
  fixedPointProperty_of_isPreconnected_compl isCompact_mandelbrotSet isConnected_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected

/-- Small neighbourhoods contract inside larger ones. -/
theorem localContractible : LocalHomotopy.LocalContractible MandelbrotSet :=
  localContractible_of_isPreconnected_compl isCompact_mandelbrotSet isConnected_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected

/-- The Mandelbrot set is strongly locally contractible. -/
theorem stronglyLocallyContractibleSpace : StronglyLocallyContractibleSpace MandelbrotSet :=
  stronglyLocallyContractibleSpace_of_isPreconnected_compl isCompact_mandelbrotSet
    isConnected_mandelbrotSet isConnected_compl_mandelbrotSet.isPreconnected

/-- The Mandelbrot set is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace MandelbrotSet := by
  have := compactSpace
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

/-- There are arcs between any two distinct parameters in the Mandelbrot set. -/
theorem arcConnectedSpace : ArcConnectedSpace MandelbrotSet := by
  have := compactSpace
  have := connectedSpace
  exact arcConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Such arcs can be taken within arbitrarily small connected neighbourhoods. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace MandelbrotSet := by
  have := compactSpace
  exact locallyArcConnectedSpace_of_completelyMetrizable_locallyConnected

end MandelbrotSet

end TopologyByExample
