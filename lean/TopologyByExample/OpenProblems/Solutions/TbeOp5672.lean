/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5671

/-!
# TBE-OP-5672: the modified telophase space is well-filtered

We prove `FrontierMined.PartialMatchModifiedTelophaseHasWellFiltered`. The modified telophase
space is sober (TBE-OP-5671: it is $T_1$ and every irreducible set is a single point, because the
copy of `[0, ∞)` is an open Hausdorff subspace and each point at infinity has a neighbourhood
missing the other), and every sober space is well-filtered. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5672

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5672: the modified telophase space is well-filtered. -/
theorem proved : FrontierMined.PartialMatchModifiedTelophaseHasWellFiltered :=
  haveI : SoberSpace ModifiedTelophase := TbeOp5671.proved
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5672
