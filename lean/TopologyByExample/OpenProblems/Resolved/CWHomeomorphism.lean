/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Theorems.PL.EulerCriterion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The homogeneous CW fixed-point obstruction

Compactness and homogeneity let us use the closed manifold isotopy
criterion. The vanishing Euler characteristic gives a fixed-point-free
homeomorphism in every possible local dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CWHomeomorphism

/-- The complex requested in TBE-OP-11643 does not exist. -/
theorem op11643 : ¬ FrontierMined.CWObstructionRowMUA11643 := by
  rintro ⟨X, _, _, _, _, _, _, hF⟩
  exact CWComplexes.cw_compact_homogeneous_eulerCharacteristicZero_not_hfpp hF

assert_standard_axioms op11643

end TopologyByExample.OpenProblems.Resolved.CWHomeomorphism
