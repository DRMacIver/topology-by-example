/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-!
# TBE-OP-5026: bihomogeneous, not strongly 2-homogeneous, not a topological group

We prove
`HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E`.
The witness is the disjoint sum `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. Each summand is
strongly 2-homogeneous, hence bihomogeneous, so the self-sum is bihomogeneous. Because each
summand is connected and nontrivial, no homeomorphism maps two points in the same summand to
points in different summands, so strong 2-homogeneity fails. The space is not Hausdorff, hence
admits no topological group structure. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5026

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5026 holds, witnessed by `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E :=
  ⟨CofinitePair.Sp, inferInstance, CofinitePair.not_admitsGroup, CofinitePair.bihomogeneous,
    CofinitePair.not_s2h, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5026
