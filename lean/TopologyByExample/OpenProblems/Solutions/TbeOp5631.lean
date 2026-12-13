/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube

/-!
# TBE-OP-5631: the Hilbert cube is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchHilbertCubeHasStrongly2Homogeneous`: any ordered pair of
distinct points of the Hilbert cube `ℕ → unitInterval` can be carried to any other by a
homeomorphism.

The Hilbert cube is locally bumpable: each point can be moved to every point of a small
neighbourhood by homeomorphisms supported in any prescribed neighbourhood
(`Sweep29HHilbertCube.hilbertCube_localBump`). It is connected and Hausdorff, and removing a
point leaves it connected (`Sweep29HHilbertCube.hilbertCube_isPreconnected_compl_singleton`).
Then the homeomorphisms supported in a connected open set act transitively on it, so one moves
the first point into place and then the second point by a homeomorphism supported in the
complement of the first (`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_localBump`). The
result is classical; these are standard arguments, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5631

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5631 holds: the Hilbert cube is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchHilbertCubeHasStrongly2Homogeneous :=
  Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_localBump
    Sweep29HHilbertCube.hilbertCube_localBump
    Sweep29HHilbertCube.hilbertCube_isPreconnected_compl_singleton

end TopologyByExample.OpenProblems.Solutions.TbeOp5631
