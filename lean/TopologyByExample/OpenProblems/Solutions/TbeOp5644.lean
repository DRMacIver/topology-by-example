/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5644: the K-topology has a non-abelian homeomorphism group

The statement asks whether any two autohomeomorphisms of the K-topology on the real line commute.
They do not. For `a ≥ 1` and `c > 0`, the map of `ℝ` that is the identity on `(-∞, a]` and
`x ↦ a + c (x - a)` on `[a, ∞)` fixes `K = {1/n}` pointwise and is a homeomorphism of the
K-topology. With `c = 2`, the maps with hinge points `1` and `2` do not commute: composing them in
one order sends `2` to `4`, in the other to `3`. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5644

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5644 fails: the K-topology on the real line does not have an abelian homeomorphism group.
-/
theorem disproved : ¬FrontierMined.PartialMatchKTopologyHasAbelianHomeomorphismGroup :=
  kTopology_not_abelianHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5644
