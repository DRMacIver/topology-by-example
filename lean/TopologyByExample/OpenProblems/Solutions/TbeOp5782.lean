/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.Theorems.ScatteredSobriety

/-!
# TBE-OP-5782: the lattice with two limit points is sober

We prove `FrontierMined.PartialMatchTwoLimitLatticeHasSober`. The lattice with two limit points
is $T_1$ and scattered. In a $T_1$ space an irreducible set with two points is dense in itself (an
open set meeting it at `x` meets the open set `{x}ᶜ` inside it as well), so in a scattered $T_1$
space every irreducible closed set is a single point, the closure of itself. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5782

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5782: the lattice with two limit points is sober. -/
theorem proved : FrontierMined.PartialMatchTwoLimitLatticeHasSober :=
  haveI := TwoLimitLattice.scatteredSpace
  Sweep29BSober.soberSpace_of_scatteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5782
