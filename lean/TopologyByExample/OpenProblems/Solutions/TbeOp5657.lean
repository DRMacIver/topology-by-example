/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-!
# TBE-OP-5657: the metric fan has a homeomorphism of infinite order

The statement asks whether every autohomeomorphism of the metric fan has finite order. It does
not. Any permutation of the points of the first spine, fixing everything else, is a homeomorphism
(a neighbourhood of the vertex contains every point of the spines from some index on, and the
other points are isolated). Identifying that spine with `ℤ` and shifting by one gives a
homeomorphism no positive power of which fixes the first point. A short argument; not claimed as
new.

The constructions are in `TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5657

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- TBE-OP-5657 fails: the metric fan does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchMetricFanHasTorsionHomeomorphismGroup :=
  metricFan_not_torsionHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5657
