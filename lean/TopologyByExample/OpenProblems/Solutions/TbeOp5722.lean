/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5722: the right order topology on the rational unit interval is a Baire space

We prove `FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasBaire`. Open sets of the
right order topology are upper sets, so every nonempty open set contains the top point `1`. A
countable intersection of dense open sets therefore contains `1`, which lies in every nonempty open
set, so the intersection is dense. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5722

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- The right order topology on the rational unit interval. -/
private abbrev X := Topology.WithUpper (Icc (0 : ℚ) 1)

/-- TBE-OP-5722: the right order topology on the rational unit interval is a Baire space. -/
theorem proved : FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasBaire := by
  let top : X := Topology.WithUpper.toUpper ⟨1, by norm_num, le_rfl⟩
  have key : ∀ U : Set X, IsOpen U → U.Nonempty → top ∈ U := by
    rintro U hU ⟨y, hy⟩
    exact Topology.IsUpper.isUpperSet_of_isOpen hU (show y ≤ top from y.property.2) hy
  refine ⟨fun f hfo hfd ↦ dense_iff_inter_open.2 fun U hU hne ↦ ⟨top, key U hU hne, ?_⟩⟩
  exact mem_iInter.2 fun n ↦ key _ (hfo n) (hfd n).nonempty

end TopologyByExample.OpenProblems.Solutions.TbeOp5722
