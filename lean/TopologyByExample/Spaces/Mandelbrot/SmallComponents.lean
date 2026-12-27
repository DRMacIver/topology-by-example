/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JordanRegions
public import TopologyByExample.Theorems.PlaneTopology.SmallJordanDomains
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Spaces.Mandelbrot.Connected
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotAccumulation
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCentres
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Sizes and contacts of Mandelbrot interior components

The Jordan discs bounded by the multiplier circles may touch
at a point. Only finitely many exceed any fixed diameter, and
each neighbourhood of each boundary point contains infinitely
many entire closed discs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample.MandelbrotInterior

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- Two distinct components can share at most one point in their closures. -/
theorem subsingleton_closure_inter {c d : ℂ} (hc : c ∈ interior mandelbrotSet)
    (hd : d ∈ interior mandelbrotSet)
    (hne : connectedComponentIn (interior mandelbrotSet) c ≠
      connectedComponentIn (interior mandelbrotSet) d) :
    (closure (connectedComponentIn (interior mandelbrotSet) c) ∩
      closure (connectedComponentIn (interior mandelbrotSet) d)).Subsingleton :=
  subsingleton_closure_inter_of_ne_component isCompact_mandelbrotSet
    isConnected_compl_mandelbrotSet.isPreconnected hc hd hne

/-- The hyperbolic components of the Mandelbrot set form a null family. -/
theorem finite_large_components {ε : ℝ} (he : 0 < ε) :
    {V ∈ connectedComponentIn (interior mandelbrotSet) '' interior mandelbrotSet |
      ε ≤ diam V}.Finite :=
  finite_large_interior_components isCompact_mandelbrotSet isConnected_mandelbrotSet.isPreconnected
    isConnected_compl_mandelbrotSet.isPreconnected he

/-- Infinitely many distinct interior components meet the neighbourhood. -/
theorem infinite_components_near {c : ℂ} (hc : c ∈ frontier mandelbrotSet)
    {U : Set ℂ} (hu : U ∈ 𝓝 c) :
    (connectedComponentIn (interior mandelbrotSet) '' (interior mandelbrotSet ∩ U)).Infinite :=
  (infinite_components_of_mem_frontier_mandelbrotSet hc hu).mono
    (image_mono (inter_subset_inter quadraticCentres_subset_interior Subset.rfl))

/-- Every neighbourhood of every boundary point of the Mandelbrot set
contains the entire closures of infinitely many interior components. -/
theorem infinite_component_closures_near {c : ℂ} (hc : c ∈ frontier mandelbrotSet)
    {U : Set ℂ} (hu : U ∈ 𝓝 c) :
    {V ∈ connectedComponentIn (interior mandelbrotSet) '' interior mandelbrotSet |
      closure V ⊆ U}.Infinite :=
  infinite_closures_interior_components_of_frequently isCompact_mandelbrotSet
    isConnected_mandelbrotSet.isPreconnected isConnected_compl_mandelbrotSet.isPreconnected
    (fun _ h ↦ infinite_components_near hc h) hu

end TopologyByExample.MandelbrotInterior
