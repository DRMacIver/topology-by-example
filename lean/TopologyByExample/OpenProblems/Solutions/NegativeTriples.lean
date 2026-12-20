/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.NegativeCylinders
import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# A T₁ ω-Lindelöf non-D space

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11272 has a positive answer. -/
public theorem negative_11272 : RankedTriple0046 := by
  obtain ⟨X, t, h, h₁, hd⟩ := Negative.exists_nonD
  refine ⟨X, t, CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr ?_, h₁, hd⟩
  intro n
  have := h n
  infer_instance

end TopologyByExample.OpenProblems.FrontierMined
