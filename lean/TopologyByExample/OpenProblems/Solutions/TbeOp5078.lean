/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5709

/-!
# TBE-OP-5078: a connected strongly 2-homogeneous space, homeomorphism group not compact-open

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694`.
The witness is the countable direct sum `RealDirectSum` of real lines with the inductive-limit
topology: it is Hausdorff and contractible (hence connected), its homeomorphism group is not a
topological group in the compact-open topology (library facts), and it is strongly
2-homogeneous (`TbeOp5709.proved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5078

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5078 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694 := by
  have : ContractibleSpace RealDirectSum := RealDirectSum.contractibleSpace
  exact ⟨RealDirectSum, inferInstance, RealDirectSum.not_compactOpenHomeoGroup, inferInstance,
    TbeOp5709.proved, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5078
