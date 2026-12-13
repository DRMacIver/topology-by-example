/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5736: `ℝP³` with an attached interval has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of real projective 3-space with a closed
interval attached at a point has finite order. It does not. Reparametrize the interval by the
piecewise-linear homeomorphism of `[0, 1]` that fixes `0` and `1` and halves `[0, 1/2]`, and fix
the rest. Its `n`-th iterate sends the midpoint of the interval to the point at parameter
`1 / 2 ^ (n + 1)`, so no positive iterate is the identity. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5736

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5736 fails: real projective 3-space with an attached interval does not have a torsion
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchRp3StickHasTorsionHomeomorphismGroup :=
  cwStick_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5736
