/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Operators.CofinitePointTests
import TopologyByExample.Theorems.CofinitePointHomology

/-!
# A Rothberger k₃-space with nonzero first homology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Adjoining a cofinite point to the real line answers TBE-OP-11481. -/
theorem op11481 : FrontierMined.RankedTriple0902 := by
  have : CompactTests.KOneHausdorff ℝ := CompactTests.t2_k1h
  have : CompactTests.KThree ℝ := CompactTests.one_three
  exact ⟨CofinitePoint ℝ, inferInstance, CofinitePoint.kThree,
    CofinitePoint.strategicallyRothberger.selection,
    CofinitePoint.not_trivialFirstHomology_of_chart Topology.IsOpenEmbedding.id
      (neg_one_lt_zero (R := ℝ)) zero_lt_one⟩

end TopologyByExample.OpenProblems.Resolved
