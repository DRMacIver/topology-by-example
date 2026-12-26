/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Operators.CofinitePointTests

/-!
# A strategically Rothberger k₃-space containing an arc

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Adjoining a cofinite point to the real line answers TBE-OP-11376. -/
theorem op11376 : FrontierMined.RankedTriple0541 := by
  have : CompactTests.KOneHausdorff ℝ := CompactTests.t2_k1h
  have : CompactTests.KThree ℝ := CompactTests.one_three
  refine ⟨CofinitePoint ℝ, inferInstance, CofinitePoint.kThree,
    CofinitePoint.strategicallyRothberger, fun h ↦ ?_⟩
  have hj := (PathConnectedSpace.joined (0 : ℝ) 1).map CofinitePoint.openEmbedding.continuous
  exact zero_ne_one (CofinitePoint.base_injective (h.eq_of_joined _ _ hj))

end TopologyByExample.OpenProblems.Resolved
