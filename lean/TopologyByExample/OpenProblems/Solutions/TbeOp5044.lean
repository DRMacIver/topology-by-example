/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5044: bihomogeneous, not strongly 2-homogeneous, not metrizable

We prove
`HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`, which is bihomogeneous,
not strongly 2-homogeneous, and not Hausdorff (hence not metrizable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5044

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5044 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.bihomogeneous, CofinitePair.not_metrizable,
    CofinitePair.not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5044
