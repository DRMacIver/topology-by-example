/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsVotes
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Union

/-!
# Preserving the choices on nearby extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Binary

variable {D : Type} [DecidableEq D] {n r : ℕ}

/-- Each smaller set in a controlled extension is obtained from its
intersection with the original set by adding at most r elements. -/
theorem bound {x y z : Finset D} (h : x ⊆ y) (hl : y.card ≤ x.card + r)
    (hz : z ⊆ y) : z.card ≤ (z ∩ x).card + r := by
  have hs : z ⊆ (z ∩ x) ∪ (y \ x) := by
    intro d hd
    by_cases hx : d ∈ x
    · exact Finset.mem_union_left _ (Finset.mem_inter.mpr ⟨hd, hx⟩)
    exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hz hd, hx⟩)
  have hc := (Finset.card_le_card hs).trans (Finset.card_union_le _ _)
  rw [Finset.card_sdiff_of_subset h] at hc
  omega

theorem near {g : Finset D → Bool} (hg : Controlled 0 n r g)
    (x : Finset D) (hx : x.card ≤ n) :
    ∃ F : Finset D, ∀ y : Finset D, x ⊆ y → y.card ≤ x.card + r →
      (∀ d ∈ F, d ∈ y → d ∈ x) → Determines n g x y := by
  choose A ha using fun t : ↥x.powerset ↦ hg t.val (Nat.zero_le _)
    ((Finset.card_le_card (Finset.mem_powerset.mp t.property)).trans hx)
    {g t.val} (isOpen_discrete _ |>.mem_nhds (mem_singleton _))
  refine ⟨Finset.univ.biUnion A, fun y hy hl hd ↦ ⟨hx, hy, fun z hz hn ↦ ?_⟩⟩
  let t : ↥x.powerset := ⟨z ∩ x, Finset.mem_powerset.mpr Finset.inter_subset_right⟩
  refine ha t z Finset.inter_subset_left hn (bound hy hl hz) ?_
  intro d hdt hdz
  exact Finset.mem_inter.mpr ⟨hdz,
    hd d (Finset.mem_biUnion.mpr ⟨t, Finset.mem_univ _, hdt⟩) (hz hdz)⟩

end Binary

end TopologyByExample.FiniteLevels
