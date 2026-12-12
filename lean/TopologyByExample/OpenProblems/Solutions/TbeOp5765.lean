/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5765: the tadpole has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of the tadpole (a circle with a closed interval
attached at one point) has finite order. It does not. Reparametrize the stem by the
piecewise-linear homeomorphism of `[0, 1]` that fixes `0` and `1` and halves `[0, 1/2]`, and fix
the loop. Its `n`-th iterate sends the midpoint of the stem to the point at parameter
`1 / 2 ^ (n + 1)`, so no positive iterate is the identity. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5765

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5765 fails: the tadpole does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchTadpoleHasTorsionHomeomorphismGroup :=
  tadpole_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5765
