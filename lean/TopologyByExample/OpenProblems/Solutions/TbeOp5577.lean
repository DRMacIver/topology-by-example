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
# TBE-OP-5577: the convergent sequence of non-Hausdorff compact spaces is well-filtered

We prove `FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasWellFiltered`. The space is
a scattered $T_1$ space, hence sober (an irreducible set with two points in a $T_1$ space is dense
in itself), and every sober space is well-filtered. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5577

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5577: the convergent sequence of non-Hausdorff compact spaces is well-filtered. -/
theorem proved : FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasWellFiltered :=
  haveI := ConvergingSequenceNonHausdorff.scatteredSpace
  haveI : SoberSpace (OnePoint (OnePoint SequentialFan × ℕ)) :=
    Sweep29BSober.soberSpace_of_scatteredSpace
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5577
