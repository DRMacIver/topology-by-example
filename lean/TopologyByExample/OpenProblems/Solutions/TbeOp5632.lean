/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube
public import TopologyByExample.Theorems.Connectedness

/-!
# TBE-OP-5632: the Hilbert cube is strongly locally homogeneous

We prove `FrontierMined.PartialMatchHilbertCubeHasStronglyLocallyHomogeneous`: every point of the
Hilbert cube `ℕ → unitInterval` has arbitrarily small open neighbourhoods `U` such that any point
of `U` can be carried to any other by a homeomorphism fixing every point outside `U`.

The Hilbert cube is locally bumpable: each point can be moved to every point of a small
neighbourhood by homeomorphisms supported in any prescribed neighbourhood
(`Sweep29HHilbertCube.hilbertCube_localBump`). It is locally connected, and in a connected open
set the homeomorphisms supported in that set act transitively on it, because their orbits are
open (`Sweep29HTwoHomogeneous.stronglyLocallyHomogeneous_of_localBump`). The result is classical;
these are standard arguments, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5632

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5632 holds: the Hilbert cube is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchHilbertCubeHasStronglyLocallyHomogeneous :=
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  Sweep29HTwoHomogeneous.stronglyLocallyHomogeneous_of_localBump
    Sweep29HHilbertCube.hilbertCube_localBump

end TopologyByExample.OpenProblems.Solutions.TbeOp5632
