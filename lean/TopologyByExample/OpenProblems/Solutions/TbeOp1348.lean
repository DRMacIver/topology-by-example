/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.SubsequentialIndependent
public import TopologyByExample.OpenProblems.Solutions.SubsequentialSplit
public import TopologyByExample.OpenProblems.Solutions.TbeOp1348.CantorMap

/-!
# Independent clopens under subsequential completeness

This is the subsequential completeness case of Koszmider and Shelah, *Independent families
in Boolean algebras with some separation properties*, Theorem 1.4. Splitting infinite clopens
produces a Cantor image, and separation along branches gives an independent family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348

/-- The infinite compactum in the catalogue statement cannot exist in ZFC. -/
theorem disproved : ¬ Opit2Ch38To55.KoszmiderSubsequentialCompleteNoIndependentC := by
  rintro ⟨K, _, _, _, _, _, hscp, hno⟩
  obtain ⟨f, hf, hsurj⟩ := cantorImage_of_split (SubsequentialSplit.exists_split hscp)
  exact hno (SubsequentialIndependent.independent_of_cantor_quotient f hf hsurj hscp)

end TopologyByExample.OpenProblems.Solutions.TbeOp1348
