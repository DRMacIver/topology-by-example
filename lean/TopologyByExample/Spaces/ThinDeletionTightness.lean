/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionCondensation
public import TopologyByExample.Spaces.ThinDeletionFull

/-!
# A tightness dichotomy for all second countable originals

Countable tightness holds exactly when every nowhere dense
set can be deleted. Otherwise tightness jumps to the successor
of the deletion bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
  {κ : Cardinal.{0}}

/-- The two possible values of the tightness of the refinement. -/
theorem dichotomy :
    ((∀ N : Set X, IsNowhereDense N → #N ≤ max ℵ₀ κ) ∧
      tightness (Space X κ) = ℵ₀) ∨
    ((∃ N : Set X, IsNowhereDense N ∧ max ℵ₀ κ < #N) ∧
      tightness (Space X κ) = Order.succ (max ℵ₀ κ)) := by
  by_cases h : ∀ N : Set X, IsNowhereDense N → #N ≤ max ℵ₀ κ
  · exact .inl ⟨h, tightness_eq_aleph0_iff.mpr (tight_of_all fun N hn ↦ ⟨hn, h N hn⟩)⟩
  push Not at h
  obtain ⟨N, hn, hc⟩ := h
  exact .inr ⟨⟨N, hn, hc⟩, upper.antisymm (lower hn hc)⟩

theorem tight_iff :
    CountablyTightSpace (Space X κ) ↔ ∀ N : Set X, IsNowhereDense N → #N ≤ max ℵ₀ κ := by
  refine ⟨fun h N hn ↦ ?_, fun h ↦ tight_of_all fun N hn ↦ ⟨hn, h N hn⟩⟩
  by_contra! hs
  have h' := lower hn hs
  rw [tightness_eq_aleph0_iff.mpr h, Order.succ_le_iff] at h'
  exact h'.not_ge (le_max_left _ _)

end TopologyByExample.ThinDeletion
