/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Blocks
import TopologyByExample.Forcing.Model.Elements

/-!
# The block condition in an earlier model

A witness family in an earlier model has the same members at every later stage. Only finite
tests occur in the conclusion of the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {R : ZFSet.{u}}

/-- The block condition descends between models with the same countable ordinals. -/
theorem Blocks.down (h : Blocks W R) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V) :
    Blocks V R := by
  intro k hk C hC hco
  unfold Blocks at h
  rw [ho, finSubsetsIn_eq_of_subset hs aleph1In_mem] at h
  obtain ⟨ξ, hξ, hh⟩ := h k hk C (hs hC) fun α hα ↦ by
    obtain ⟨β, hβ, D, hD, hm, hne, ha, hb, hd⟩ := hco α hα
    refine ⟨β, hβ, D, hs hD, hm, hne, ha, hb, fun A hA s hss ↦ ?_⟩
    obtain ⟨hsb, hsa, f, hf, hfb⟩ := hd A hA s hss
    exact ⟨hsb, hsa, f, hs hf, hfb⟩
  refine ⟨ξ, hξ, fun F hF ↦ ?_⟩
  obtain ⟨β, hβ, D, -, hm, hd⟩ := hh F hF
  exact ⟨β, hβ, D, (of_pair_mem (trans hC hm)).2, hm, hd⟩

end TopologyByExample.Forcing.LabelCovers
