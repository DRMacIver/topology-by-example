/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# Failure of ω-boundedness in right-order tails

The closure of the least tail point contains every point in the tail. No member of the
increasing open cover by bounded initial segments contains all these points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.RightOrderOmegaOneTail

/-- The right-order tail extension is never ω-bounded, even when the base is empty. -/
theorem not_omegaBounded {X : Type*} [TopologicalSpace X] :
    ¬∀ s : Set (RightOrderOmegaOneTail X), s.Countable → IsCompact (closure s) := by
  intro h
  have hc := h {inr ⊥} (countable_singleton _)
  have hm : Monotone (upTo (X := X)) := by
    intro α β hab z hz
    rcases z with x | γ
    · trivial
    · exact (show γ ≤ α from hz).trans hab
  obtain ⟨α, hα⟩ := hc.elim_directed_cover upTo isOpen_upTo (by
    intro z _
    rcases z with x | β
    · exact mem_iUnion.mpr ⟨⊥, trivial⟩
    · exact mem_iUnion.mpr ⟨β, (le_rfl : β ≤ β)⟩) hm.directed_le
  obtain ⟨β, hβ⟩ := exists_gt α
  exact hβ.not_ge (hα ((specializes_inr_inr (bot_le : ⊥ ≤ β)).mem_closure))

end TopologyByExample.RightOrderOmegaOneTail
