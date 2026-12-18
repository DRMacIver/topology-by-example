/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.GroupCellularity

/-!
# Four group cellularity questions

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.GroupCellularity

open FrontierMined TopologyByExample.GroupCellularity

/-- TBE-OP-9368. -/
theorem disproved9368 : ¬ Curated100Frontier9368 := by
  rintro ⟨X, t, g, k, h⟩
  exact h ccc_of_sigmaCompact

/-- TBE-OP-9603. -/
theorem disproved9603 : ¬ Curated100Frontier9603 := by
  rintro ⟨X, t, g, k, h⟩
  exact h ccc_of_pseudocompact

/-- TBE-OP-9367. -/
theorem disproved9367 : ¬ Curated100Frontier9367 := by
  rintro ⟨X, t, g, k, h⟩
  exact h ccc_of_pseudocompact

/-- TBE-OP-8400. -/
theorem disproved8400 : ¬ Curated100Frontier8400 := by
  rintro ⟨X, t, g, k, h⟩
  exact h ccc_of_pseudocompact

end TopologyByExample.OpenProblems.Solutions.GroupCellularity
