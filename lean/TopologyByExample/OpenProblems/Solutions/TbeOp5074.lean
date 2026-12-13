/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
public import TopologyByExample.OpenProblems.Solutions.TbeOp5709

/-!
# TBE-OP-5074: bihomogeneous, not compact-open homeomorphism group, not strongly 2-homogeneous

We prove
`HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5`.
The witness is `RealDirectSum ⊕ RealDirectSum`. Since `RealDirectSum` is strongly 2-homogeneous
(`TbeOp5709.proved`), it is bihomogeneous, so its self-sum is bihomogeneous. It is connected and
nontrivial, so its self-sum is not strongly 2-homogeneous; and its homeomorphism group is not
compact-open topological, which reflects to the self-sum. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5074

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

/-- TBE-OP-5074 holds, witnessed by `RealDirectSum ⊕ RealDirectSum`. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 :=
  have : StronglyTwoHomogeneousSpace RealDirectSum := TbeOp5709.proved
  have : BihomogeneousSpace RealDirectSum := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have : PreconnectedSpace RealDirectSum := RealDirectSum.connectedSpace.toPreconnectedSpace
  have : Nontrivial RealDirectSum := RealDirectSum.nontrivial
  have : Nonempty RealDirectSum := RealDirectSum.nonempty
  ⟨RealDirectSum ⊕ RealDirectSum, inferInstance, bihomogeneous_sum_self,
    not_compactOpenHomeoGroup_sum_left RealDirectSum.not_compactOpenHomeoGroup,
    not_s2h_sum_of_connected_nontrivial, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5074
