/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

/-!
# TBE-OP-5764: the tadpole has a countable dispersion set

We prove `FrontierMined.PartialMatchTadpoleHasHasCountableDispersionSet`.
Take the function equal to `min t (1 - t)` at parameter `t` along the loop and to `t` along the
stem (and `0` at the branch point); it is continuous and takes each value at most three times.
A continuous real function with countable fibres on a completely regular Hausdorff space makes
the preimage of the rationals a countable dispersion set: a connected set avoiding it is mapped
onto a connected set of irrationals, a single point, so it lies in one countable fibre and is a
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5764

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5764 holds: the tadpole has a countable dispersion set. -/
theorem proved : FrontierMined.PartialMatchTadpoleHasHasCountableDispersionSet := by
  have := Tadpole.compactSpace
  exact Sweep29CDispersion.hasCountableDispersionSet_of_countable_fibers
    Sweep29CDispersion.continuous_tadpoleHeight Sweep29CDispersion.tadpoleHeight_fiber

end TopologyByExample.OpenProblems.Solutions.TbeOp5764
