/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5780

/-!
# TBE-OP-5781: the lattice with two limit points is not locally compact

We prove `¬ FrontierMined.PartialMatchTwoLimitLatticeHasLocallyCompact`. A locally compact space
is core-compact, and the lattice with two limit points is not core-compact (TBE-OP-5780): an open
set containing the column limit contains a whole column, which cannot be covered by finitely many
members of the cover of the neighbourhood of that limit by the later columns and the singletons of
lattice points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5781

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5781: the lattice with two limit points is not locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchTwoLimitLatticeHasLocallyCompact :=
  fun h ↦ TbeOp5780.disproved (@coreCompactSpace_of_locallyCompactSpace _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5781
