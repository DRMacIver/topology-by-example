/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.TbeOp5566

/-!
# TBE-OP-5565: the compact complement topology is core-compact

We prove `FrontierMined.PartialMatchCompactComplementHasCoreCompact`. The compact complement
topology is locally compact (TBE-OP-5566: the complement of a Euclidean open set `O` with compact
closure missing `x` is a compact neighbourhood of `x`), and every locally compact space is
core-compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5565

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5565: the compact complement topology is core-compact. -/
theorem proved : FrontierMined.PartialMatchCompactComplementHasCoreCompact :=
  haveI := TbeOp5566.locallyCompactSpace
  coreCompactSpace_of_locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5565
