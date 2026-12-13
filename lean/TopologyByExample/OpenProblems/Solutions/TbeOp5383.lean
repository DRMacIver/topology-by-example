/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

/-!
# TBE-OP-5383: countably many disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66`:
there is a completely metrizable separable space that is not path connected, bihomogeneous, not
admits a topological group structure.

The witness is `Q × ℕ`, countably many disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is Polish, bihomogeneous (a product of bihomogeneous spaces) and hence homogeneous, neither
compact nor connected (nor path connected). It admits no topological group structure: in a
topological group the connected component of the identity is a subgroup, here a copy of the
Hilbert cube, and a nontrivial topological group cannot have the fixed-point property
(translations move every point), whereas the Hilbert cube has it. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5383

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5383 holds: the product of the Hilbert cube with the discrete space `ℕ` is a completely
metrizable separable space that is not path connected, bihomogeneous, not admits a topological group
structure. -/
theorem proved :
    PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66 :=
  ⟨(ℕ → unitInterval) × ℕ, inferInstance,
    Sweep29FWitnesses.hcNat_not_admitsTopologicalGroupStructure,
    Sweep29FWitnesses.hcNat_bihomogeneous,
    inferInstance,
    Sweep29FWitnesses.hcNat_not_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5383
