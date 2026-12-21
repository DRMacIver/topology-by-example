/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import all TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherProperties
import TopologyByExample.Theorems.Consolidated.DeepPart02

/-!
# The long ray power times the lexicographic square

The normality theorem used for TBE-OP-5216 also gives the regular example
required by TBE-OP-11695, since the product is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.LongRayPowerLexicographicSquare

open Solutions.TbeOp5216

/-- TBE-OP-11695. The long ray power prevents weak local compactness and the lexicographic
square prevents path connectedness. -/
public theorem op11695 : FrontierMined.GeneralObstructionRowMUA11695 := by
  have : NormalSpace ((ℕ → LongRay) × LexicographicSquare) := normalSpace_witness
  have : LocallyConnectedSpace (ℕ → LongRay) := locallyConnectedSpace_pi_nat_longRay
  have : CountablyCompactSpace (ℕ → LongRay) :=
    countablyCompactSpace_of_omegaBounded (omegaBounded_pi_nat longRay_omegaBounded)
  refine ⟨(ℕ → LongRay) × LexicographicSquare, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, inferInstance,
    Solutions.Deep1OtherPropsSpaces.countablyCompactSpace_prod_of_compact_right, ?_⟩
  · exact fun h ↦ LexicographicSquare.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.mp h).2
  · exact fun h ↦ LongRay.not_compactSpace
      (weaklyLocallyCompactSpace_pi_nat_iff.mp (weaklyLocallyCompactSpace_prod_iff.mp h).1)

end TopologyByExample.OpenProblems.Resolved.LongRayPowerLexicographicSquare
