/-
Copyright (c) 2026 Stepan, Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Stepan, Vadim
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.FubiniPowers

/-! # TBE-OP-3012. Mutual continuous images need not be homeomorphic

The original mathematical argument was developed with ChatGPT under the direction of
Vadim. The Lean formalisation was written by OpenAI Codex (GPT-6) under the
direction of Stepan. ChatGPT (GPT-6.2), under the direction of Vadim, adapted
the formalisation to this repository.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TBE3012

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- The Fubini square and cube refute the proposed implication. -/
theorem disproved :
    ¬ HartVanMillBiContinuousImageUltrafiltersHomeomorphicCantor := by
  intro h
  obtain ⟨v, w, hv, hw, f, g, hn⟩ := FubiniPowers.counterexample
  obtain ⟨homeo⟩ := h v w hv hw f g
  exact hn.false homeo

end TopologyByExample.OpenProblems.Resolved.TBE3012
