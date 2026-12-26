/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.CompactGDeltaTightness

/-!
# TBE-OP-11352. A compact Gδ space of uncountable tightness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- Adjoin a point of uncountable tightness to the product of the initial-chain
space and the cofinite naturals. The resulting space is compact, hence k₁. -/
public theorem compactGDeltaUncountableTightness : FrontierMined.RankedTriple0431 :=
  ⟨NonseparableTip.Space InitialChains.Space, inferInstance,
    NonseparableTip.not_countablyTight InitialChains.not_separable, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
