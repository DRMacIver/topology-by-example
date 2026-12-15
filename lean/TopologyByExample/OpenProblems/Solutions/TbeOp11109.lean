/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.OpenProblems.Solutions.TbeOp5386
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# A contractible Corson compact space without the fixed-point property (TBE-OP-11109)

The solution of TBE-OP-5386 gives a compact, contractible, separable, completely metrizable space
(Kinoshita's continuum) failing the fixed-point property. Every compact metrizable separable space
is Eberlein compact, hence Corson compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11109

/-- TBE-OP-11109 has a positive answer: Kinoshita's continuum is contractible and Corson compact
and fails the fixed-point property. -/
theorem curated100Frontier11109 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11109 := by
  obtain ⟨X, _, hc, hm, hcon, hfp, hsep⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  exact ⟨X, inferInstance, hcon, CompactHausdorff.eberleinCompact_corsonCompact
    (h := CompactHausdorff.compact_metrizable_eberleinCompact), hfp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11109
