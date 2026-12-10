/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.PointPermutationHomeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5520

/-!
# TBE-OP-5521: Appert space does not have a finite homeomorphism group

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasFiniteHomeomorphismGroup`. The homeomorphism
group of Appert space is uncountable (TBE-OP-5520): exchanging `2k + 1` and `2k + 2` for all `k` in
a set `S ⊆ ℕ` is a homeomorphism, and distinct sets give distinct homeomorphisms. In particular it
is infinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5521

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5521 fails: Appert space does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasFiniteHomeomorphismGroup :=
  not_finite_of_not_countable TbeOp5520.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp5521
