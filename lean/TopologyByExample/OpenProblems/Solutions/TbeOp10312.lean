/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.SubmetrizableCountablyParacompactRegular

/-!
# TBE-OP-10312

TBE-OP-10312: every countably paracompact submetrizable space is regular. The proof uses
`TopologyByExample.Theorems.SubmetrizableCountablyParacompactRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10312

open TopologyByExample.SubmetrizableCountablyParacompactRegular

/-- TBE-OP-10312: every countably paracompact submetrizable space is regular. -/
theorem not_curated100Frontier10312 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10312 := by
  rintro ⟨X, _, hcp, hsm, hreg⟩
  exact hreg regularSpace_of_countablyParacompact_of_submetrizable

end TopologyByExample.OpenProblems.Solutions.TbeOp10312
