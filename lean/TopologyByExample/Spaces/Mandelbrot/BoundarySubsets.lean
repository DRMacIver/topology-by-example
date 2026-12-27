/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotBoundary
public import TopologyByExample.Theorems.PlaneTopology.HereditaryFrontiers
import TopologyByExample.Theorems.SuslinianFamilies
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Connected subsets of the Mandelbrot boundary

The unlinked angle criterion gives finite Suslinianity of the boundary.
It rules out nondegenerate indecomposable subcontinua and implies local
connectedness even for connected subsets which are not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace MandelbrotBoundary

/-- Only finitely many members of a disjoint family of subcontinua
can have diameter bounded below by a fixed positive number. -/
theorem isFinitelySuslinian : IsFinitelySuslinian (frontier mandelbrotSet) := by
  have := locallyConnectedSpace_mandelbrotSet
  exact isFinitelySuslinian_frontier isCompact_mandelbrotSet
    isConnected_mandelbrotSet.isPreconnected isConnected_compl_mandelbrotSet.isPreconnected

/-- Disjoint families of nondegenerate boundary continua are countable. -/
theorem countable_subcontinua (𝒜 : Set (Set MandelbrotBoundary))
    (ha : ∀ A ∈ 𝒜, IsCompact A ∧ IsConnected A ∧ A.Nontrivial)
    (hd : 𝒜.PairwiseDisjoint id) : 𝒜.Countable :=
  isFinitelySuslinian.countable_subcontinua 𝒜 ha hd

/-- Every connected subset of the Mandelbrot boundary, including those
which are not closed, is locally connected. -/
theorem hereditarilyLocallyConnected (A : Set MandelbrotBoundary) (hc : IsConnected A) :
    LocallyConnectedSpace A :=
  isFinitelySuslinian.hereditarilyLocallyConnected
    (isCompact_iff_compactSpace.mpr compactSpace) A hc.isPreconnected

/-- No nondegenerate indecomposable continuum can be embedded in the
Mandelbrot boundary. -/
theorem hereditarilyDecomposableSpace : HereditarilyDecomposableSpace MandelbrotBoundary :=
  isFinitelySuslinian.hereditarilyDecomposableSpace

end MandelbrotBoundary

end TopologyByExample
