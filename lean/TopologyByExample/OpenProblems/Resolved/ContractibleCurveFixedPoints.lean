/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.ContractibleCurveFixedPoints

/-!
# Fixed points in contractible compacta of dimension at most one

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Resolved.ContractibleCurveFixedPoints

/-- No contractible compact Polish space of dimension at most one lacks fixed points. -/
public theorem disproved : ¬ FrontierMined.PolishObstructionRowMUA11622 := by
  rintro ⟨Y, _, _, _, _, _, hn, _⟩
  exact hn fixedPointProperty_of_contractible_dimAtMostOne

end TopologyByExample.OpenProblems.Resolved.ContractibleCurveFixedPoints
