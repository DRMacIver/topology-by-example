/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.BingFunctionsCylinders
import TopologyByExample.Spaces.BingFunctionsHomotopy
import TopologyByExample.Spaces.BingFunctionsShrinking
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A shrinking LC¹ space without strong collectionwise normality

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11402. Use pointwise convergence at the principal evaluations. -/
theorem lcOne_shrinking_not_stronglyCollectionwiseNormal : FrontierMined.RankedTriple0623 :=
  ⟨BingFunctions.Space ℝ, inferInstance,
    LocalHomotopy.one_of_simple (LocalHomotopy.simple_of_local BingFunctions.localContractible),
    BingFunctions.shrinking, BingFunctions.not_stronglyCollectionwiseNormal⟩

assert_standard_axioms lcOne_shrinking_not_stronglyCollectionwiseNormal

end TopologyByExample.OpenProblems.Resolved
