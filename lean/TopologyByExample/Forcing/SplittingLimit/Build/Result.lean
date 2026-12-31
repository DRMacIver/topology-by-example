/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Instructions
import TopologyByExample.Forcing.SplittingLimit.Build.Outcomes
import TopologyByExample.Forcing.SplittingLimit.Build.Recurrence

/-!
# An inverse system satisfying the splitting instructions

Under CH a single system satisfies the tests of any prescribed table together
with the two path requirements and recurrence for the register of perfect sets.
The prescribed table can in particular be supplied by a diamond sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel Build

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

/-- Simultaneous construction of the splitting system, the perfect-set register
and all the prescribed tests. -/
theorem exists_instructions (hCH : CHIn V) (hT : T ∈ V) :
    ∃ H J, System V H J ∧ Instructions V T H J := by
  obtain ⟨g, hg⟩ := exists_calendar hCH
  obtain ⟨L, hl, hd⟩ := exists_chain hT hg.mem
  have h : Outcome V T g L := ⟨hg, hl, hd⟩
  refine ⟨_, _, h.system, ?_, fun _ ha _ _ hc ↦ h.select ha hc,
    fun _ ha _ _ hc ↦ h.avoid ha hc, fun _ hf ↦ h.recurrent hf⟩
  intro a ha _
  exact h.answer ha (apply_mem hT (trans aleph1In_mem ha)) (h.tests ha).fixed

end TopologyByExample.Forcing.SplittingLimit
