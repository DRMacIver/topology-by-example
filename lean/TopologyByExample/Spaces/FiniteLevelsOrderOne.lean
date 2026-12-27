/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPairs
public import TopologyByExample.Spaces.FiniteLevelsSmall
public import TopologyByExample.Spaces.FiniteLevelsCone

/-!
# Subparacompactness of the positive levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Infinite D] {k n : ℕ}

/-- For a nontrivial range of positive sizes the threshold is ℵ₁. -/
theorem order_one (hp : 0 < k) (h : k < n) :
    SubparacompactSpace (Point D k n) ↔ #D ≤ aleph 1 := by
  refine ⟨fun hs ↦ le_of_not_gt fun hg ↦ ?_, subpara h⟩
  obtain ⟨s, _, he⟩ := (infinite_univ (α := D)).exists_subset_card_eq (k - 1)
  let E := cone s (k := k) (by rw [he, Nat.sub_add_cancel hp]) h
  exact E.not_subpara (hg.trans_eq (mk_compl_finset_of_infinite s).symm) hs

theorem not_subpara (hp : 0 < k) (h : k < n) (hg : #D = 2 ^ 𝔠) :
    ¬SubparacompactSpace (Point D k n) := by
  rw [order_one hp h, hg]
  exact (aleph_one_le_continuum.trans_lt (cantor 𝔠)).not_ge

end Point

end TopologyByExample.FiniteLevels
