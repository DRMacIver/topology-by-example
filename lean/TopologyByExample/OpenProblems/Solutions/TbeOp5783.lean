/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.Theorems.ScatteredSobriety

/-!
# TBE-OP-5783: the lattice with two limit points is well-filtered

We prove `FrontierMined.PartialMatchTwoLimitLatticeHasWellFiltered`. The lattice with two limit
points is a scattered $T_1$ space, hence sober (an irreducible set with two points in a $T_1$ space
is dense in itself), and every sober space is well-filtered. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5783

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5783: the lattice with two limit points is well-filtered. -/
theorem proved : FrontierMined.PartialMatchTwoLimitLatticeHasWellFiltered :=
  haveI := TwoLimitLattice.scatteredSpace
  haveI : SoberSpace TwoLimitLattice := Sweep29BSober.soberSpace_of_scatteredSpace
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5783
