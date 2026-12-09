/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.SakaiReflection

/-!
# A realcompact Sokolov space which fails to be Lindelöf

Sakai's ordinal example solves Tkachuk's question. Applying the tuple reflection theorem
to closed sets puts the retracted tuples back in the original closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2295
open SakaiOrdinal QagtPartQ2

/-- Sakai's ordinal space has the Sokolov property. -/
theorem sokolov (φ : ℝ → OmegaOne) : IsSokolovSpace (X φ) := by
  refine ⟨inferInstance, fun F hF ↦ ?_⟩
  obtain ⟨r, hr, hnet, E, hE⟩ := exists_reflection φ (fun n _ ↦ F n)
  exact ⟨r, hr, hnet, fun n p hp ↦ closure_minimal (hE n 0).2.1 (hF n) ((hE n 0).2.2 p hp)⟩

/-- A realcompact Sokolov space need not be Lindelöf. -/
theorem disproved : ¬ TkachukSokolovRealcompactIsLindelof := by
  obtain ⟨φ, hφ⟩ := exists_height
  have hr := realcompact φ
  exact fun h ↦ not_lindelof φ hφ (h _ (sokolov φ)
    ⟨inferInstance, C(X φ, ℝ), realEvaluation, hr.isClosedEmbedding_realEvaluation⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2295
