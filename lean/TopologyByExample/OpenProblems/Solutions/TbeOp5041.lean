/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5041: bihomogeneous, not a topological group, not connected

We prove
`HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`, which is bihomogeneous,
disconnected, and not Hausdorff (hence admits no topological group structure). A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5041

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5041 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.not_admitsGroup, CofinitePair.bihomogeneous,
    CofinitePair.not_preconnected, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5041
