/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.HomogeneousSigmaErdos

/-!
# A nonpseudocompact homogeneous space with the fixed-point property

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-11114, using the Σ-product based at a projection. -/
theorem homogeneousSigma11114 : FrontierMined.Curated100Frontier11114 :=
  ⟨HomogeneousSigma.Space CompleteErdosInfinity ℝ, inferInstance, HomogeneousSigma.erdos ℝ⟩

end TopologyByExample.OpenProblems.Solutions
