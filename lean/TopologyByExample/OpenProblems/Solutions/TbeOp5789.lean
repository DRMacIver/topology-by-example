/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.Theorems.ScatteredSobriety

/-!
# TBE-OP-5789: van Douwen's anti-Hausdorff Fréchet space is not sober

We prove `¬ FrontierMined.PartialMatchVanDouwenSpaceHasSober`. Van Douwen's space is an infinite
$T_1$ space in which any two nonempty open sets meet. The whole space is then an irreducible closed
set, and it is not the closure of a point, since points are closed and the space has more than one
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5789

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5789: van Douwen's anti-Hausdorff Fréchet space is not sober. -/
theorem disproved : ¬ FrontierMined.PartialMatchVanDouwenSpaceHasSober :=
  Sweep29BSober.not_soberSpace_of_preirreducibleSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5789
