/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# TBE-OP-5778: the torus is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchTorusHasStrongly2Homogeneous`: the torus `Circle × Circle` is
strongly 2-homogeneous, that is, any ordered pair of distinct points can be carried to any other
by a homeomorphism.

The torus is strongly locally homogeneous (a homogeneous finite-dimensional CW complex), connected,
Hausdorff, and stays connected after removing a point. In such a space the homeomorphisms supported
in a connected open set act transitively on it, so one first moves the first point into place and
then moves the second point by a homeomorphism supported in the complement of the first
(`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous`). A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5778

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.CWComplexes
  TopologyByExample.CWManifolds

/-- TBE-OP-5778 holds: the torus `Circle × Circle` is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchTorusHasStrongly2Homogeneous := by
  have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  have : PathConnectedSpace Circle :=
    pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
  have : CWComplexSpace (Circle × Circle) := torus_cwComplexSpace
  have : FiniteDimensionalSpace (Circle × Circle) := cw_compact_finiteDimensional
  have : HomogeneousSpace (Circle × Circle) := topologicalGroup_homogeneous (Circle × Circle)
  have : StronglyLocallyHomogeneousSpace (Circle × Circle) :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  exact Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous
    torus_compl_singleton_isPreconnected

end TopologyByExample.OpenProblems.Solutions.TbeOp5778
