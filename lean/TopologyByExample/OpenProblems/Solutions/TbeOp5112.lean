/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5708

/-!
# TBE-OP-5112: a non-metrizable topological group with non-abelian homeomorphism group

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C`:
there is a $T_0$ space admitting a topological group structure, not metrizable, whose
homeomorphism group is not abelian. The witness is the countable direct sum `RealDirectSum` of
real lines with the inductive-limit topology. It is a topological group and strongly locally
homogeneous (library facts), it is not metrizable (`TbeOp5708.disproved`), and it is not discrete
(a discrete space would have a compact-open topological homeomorphism group, which the library
shows fails here); a strongly locally homogeneous $T_0$ space with abelian homeomorphism group is
discrete (`HomeoGroups.slh_abelian_t0_discrete`), so the homeomorphism group is not abelian.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5112

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5112 holds, witnessed by the countable direct sum of real lines. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C := by
  refine ⟨RealDirectSum, inferInstance, ?_, RealDirectSum.admitsTopologicalGroupStructure,
    TbeOp5708.disproved, inferInstance⟩
  intro habel
  have : StronglyLocallyHomogeneousSpace RealDirectSum :=
    RealDirectSum.stronglyLocallyHomogeneousSpace
  have : DiscreteTopology RealDirectSum := HomeoGroups.slh_abelian_t0_discrete
  exact RealDirectSum.not_compactOpenHomeoGroup HomeoGroups.discrete_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5112
