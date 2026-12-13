/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29CDispersion

/-!
# TBE-OP-5581: the countable metric hedgehog has a countable dispersion set

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet`.
The norm of `ℓ¹` restricted to the hedgehog is continuous and takes each value at most once on
each of the countably many spines.
A continuous real function with countable fibres on a completely regular Hausdorff space makes
the preimage of the rationals a countable dispersion set: a connected set avoiding it is mapped
onto a connected set of irrationals, a single point, so it lies in one countable fibre and is a
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5581

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5581 holds: the countable metric hedgehog has a countable dispersion set. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet :=
  Sweep29CDispersion.hasCountableDispersionSet_of_countable_fibers (by fun_prop)
    Sweep29CDispersion.hedgehog_fiber

end TopologyByExample.OpenProblems.Solutions.TbeOp5581
