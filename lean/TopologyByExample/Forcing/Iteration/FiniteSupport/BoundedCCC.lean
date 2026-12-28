/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition

/-!
# Bounded antichains and the countable chain condition

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A preorder on `ω₁` with bounded antichains is ccc. -/
theorem BoundedPreorder.relCCC {N : Set ZFSet.{u}} [TransitiveModel N] {R : ZFSet.{u}}
    (h : BoundedPreorder N (aleph1In N) R) : FSFrame.RelCCC N (aleph1In N) R := by
  intro A hA hAW hAa
  obtain ⟨α, hα, hb⟩ := h.bounded A hA fun p hp ↦ ⟨hAW hp, hAa p hp⟩
  have hα' := isLimitOrdinal_aleph1In.2.2 α hα
  refine isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hα') (fun ξ hξ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hα')
  rcases (isOrdinal_aleph1In.mem (hAW hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
    h1 | h1 | h1
  · exact ZFSet.mem_insert_of_mem _ h1
  · exact h1 ▸ ZFSet.mem_insert _ _
  · exact (hb ξ hξ h1).elim

end TopologyByExample.Forcing
