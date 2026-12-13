/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Theorems.ScatteredSobriety

/-!
# TBE-OP-5576: the convergent sequence of non-Hausdorff compact spaces is sober

We prove `FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasSober`. The space is $T_1$
and scattered. In a $T_1$ space an irreducible set with two points is dense in itself (an open set
meeting it at `x` meets the open set `{x}ᶜ` inside it as well), so in a scattered $T_1$ space every
irreducible closed set is a single point, the closure of itself. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5576

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5576: the convergent sequence of non-Hausdorff compact spaces is sober. -/
theorem proved : FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasSober :=
  haveI := ConvergingSequenceNonHausdorff.scatteredSpace
  Sweep29BSober.soberSpace_of_scatteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5576
