/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5375: two disjoint Hilbert cubes as a Polish witness

We prove `FrontierMined.PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional`:
there is a completely metrizable separable space that is not connected, homogeneous, not
finite-dimensional.

The witness is the topological sum `Q ⊕ Q` of two copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is compact metrizable, homogeneous (the Hilbert cube is homogeneous, and the swap of the two
copies moves either copy onto the other), disconnected, and not finite-dimensional (it contains a
closed copy of the Hilbert cube, which is not finite-dimensional). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5375

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5375 holds: the sum of two Hilbert cubes is a completely metrizable separable space that
is not connected, homogeneous, not finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional :=
  ⟨(ℕ → unitInterval) ⊕ (ℕ → unitInterval), inferInstance,
    inferInstance,
    Sweep29FWitnesses.hcSum_not_preconnected,
    Sweep29FWitnesses.hcSum_not_finiteDimensional,
    Sweep29FWitnesses.hcSum_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5375
