/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5423: two disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional`: there
is a completely metrizable separable space that is not connected, bihomogeneous, not
countable-dimensional.

The witness is `Q × {0, 1}`, two disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`. It is
compact metrizable and bihomogeneous (a product of bihomogeneous spaces: the Hilbert cube is
bihomogeneous, and the two-point group is), it is disconnected, and it is not
countable-dimensional (the Hilbert cube is not weakly infinite-dimensional, hence not
countable-dimensional, and it embeds in the product). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5423

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5423 holds: the product of the Hilbert cube with a two-point space is a completely
metrizable separable space that is not connected, bihomogeneous, not countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional :=
  ⟨(ℕ → unitInterval) × Bool, inferInstance,
    Sweep29FWitnesses.hcBool_bihomogeneous,
    inferInstance,
    Sweep29FWitnesses.hcBool_not_preconnected,
    Sweep29FWitnesses.hcBool_not_countableDimensional,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5423
