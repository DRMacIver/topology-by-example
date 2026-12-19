/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.CrossFanStars
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The cross fan for TBE-OP-11427

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.CrossFanSolution

/-- The cross fan has KC square and star-finite refinements but is not fully T₄. -/
public theorem op11427 : FrontierMined.RankedTriple0687 := by
  refine ⟨CrossFan, inferInstance, ?_, inferInstance, CrossFan.stronglyParacompact⟩
  intro h
  have : T4Space CrossFan := ⟨⟩
  exact CrossFan.not_t2Space inferInstance

assert_standard_axioms op11427

end TopologyByExample.OpenProblems.Solutions.CrossFanSolution
