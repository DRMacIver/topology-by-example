/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5092: bihomogeneous, not a topological group, not compact, metrizable

We prove
`HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0`.
The witness is `RealProjectivePlane × ℕ` (with `ℕ` discrete). It is metrizable, non-compact, and
bihomogeneous. It admits no topological group structure because the connected component of the
identity would be a topological group homeomorphic to `RealProjectivePlane`, contradicting that
`RealProjectivePlane` admits no topological group structure. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5092

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5092 holds, witnessed by `RealProjectivePlane × ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0 :=
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  ⟨RealProjectivePlane × ℕ, inferInstance, RP2.prodNat_not_admitsGroup, RP2.prodNat_bihomogeneous,
    RP2.prodNat_not_compact, RP2.prodNat_metrizable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5092
