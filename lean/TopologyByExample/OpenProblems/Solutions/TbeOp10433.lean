/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CountablyParacompactSubmetrizable

/-!
# Countably paracompact submetrizable spaces are semiregular (TBE-OP-10433)

Countably paracompact submetrizable spaces are regular
(`TopologyByExample.regularSpace_of_countablyParacompactSpace_of_submetrizableSpace`), hence
semiregular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10433

/-- TBE-OP-10433 fails: countably paracompact submetrizable spaces are semiregular. -/
theorem not_curated100Frontier10433 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10433 := by
  rintro ⟨X, _, h1, h2, h3⟩
  have := regularSpace_of_countablyParacompactSpace_of_submetrizableSpace (X := X)
  exact h3 inferInstance


end TopologyByExample.OpenProblems.Solutions.TbeOp10433
