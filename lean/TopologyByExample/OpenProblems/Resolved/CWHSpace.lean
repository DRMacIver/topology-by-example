/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Theorems.CWFixedPoints.HSpace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points on a CW H-space with nontrivial reduced rational homology

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CWHSpace

/-- The compact connected CW H-space requested in TBE-OP-11640 does not exist. -/
theorem op11640 : ¬ FrontierMined.CWObstructionRowMUA11640 := by
  rintro ⟨X, _, _, _, _, _, h, hf⟩
  exact CWComplexes.cw_compact_connected_hSpace_not_rationallyAcyclic_not_fixedPointProperty h hf

assert_standard_axioms op11640

end TopologyByExample.OpenProblems.Resolved.CWHSpace
