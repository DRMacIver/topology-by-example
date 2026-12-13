/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.SorgenfreyPlane

/-!
# TBE-OP-4935: a countably paracompact space whose countable power is not countably paracompact

We disprove `FrontierMined.TransferCountablePowerCountablyParacompact`. The Sorgenfrey line is
paracompact, but its countable power contains the Sorgenfrey plane as a closed retract (the
first two coordinates), and the Sorgenfrey plane is not countably paracompact. Countable
paracompactness passes to closed subspaces. The argument is elementary given the failure for
the Sorgenfrey plane; it was proposed by OpenAI's Codex. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4935

open scoped SorgenfreyLine

/-- Countable paracompactness fails to be preserved by countable powers. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerCountablyParacompact := by
  intro h
  have : ParacompactSpace ℝₗ := paracompactSpace_of_regularSpace_of_lindelofSpace
  have : CountablyParacompactSpace (ℕ → ℝₗ) := h ℝₗ inferInstance
  let e (p : ℝₗ × ℝₗ) (n : ℕ) := if n = 0 then p.1 else p.2
  let r (f : ℕ → ℝₗ) := (f 0, f 1)
  have he : Continuous e := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa [e, hn] using (continuous_fst : Continuous (Prod.fst : ℝₗ × ℝₗ → ℝₗ))
    · simpa [e, hn] using (continuous_snd : Continuous (Prod.snd : ℝₗ × ℝₗ → ℝₗ))
  have hr : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have hleft : Function.LeftInverse r e := fun _ ↦ rfl
  exact SorgenfreyLine.not_countablyParacompactSpace_prod
    (hleft.isClosedEmbedding hr he).countablyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4935
