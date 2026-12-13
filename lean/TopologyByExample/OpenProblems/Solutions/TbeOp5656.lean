/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5656: the metric fan has infinitely many autohomeomorphisms

The statement asks whether the metric fan has a finite homeomorphism group. It does not. A set
containing the vertex is open exactly when it contains every point of the spines from some index
on, and every other point is isolated, so any permutation of the points of the first spine, fixing
everything else, is a homeomorphism. Swapping the first point of that spine with the `(n+1)`-st,
for `n ∈ ℕ`, gives infinitely many distinct ones. A short argument; not claimed as new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5656

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5656 fails: the metric fan does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMetricFanHasFiniteHomeomorphismGroup :=
  metricFan_not_finiteHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5656
