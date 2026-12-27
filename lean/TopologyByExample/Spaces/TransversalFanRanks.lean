/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanSeparation

/-!
# Compact sets in transversal fans

The levels of isolated nodes are clopen discrete, while the tips are
closed discrete. A compact set meets each in only finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Space

variable {K : Type} (M : Data K)

/-- The nodes at a fixed level. -/
def rank (n : ℕ) : Set M.Space := {p | ∃ u : M.Node, u.n = n ∧ p = node u}

theorem rank_clopen (n : ℕ) : IsClopen (M.rank n) := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff]
    intro x _
    refine ⟨n + 1, fun p hp ↦ ?_⟩
    rintro ⟨u, rfl, rfl⟩
    exact Nat.not_succ_le_self _ (node_mem_basic.mp hp).1
  rw [isOpen_iff]
  rintro _ ⟨_, _, h⟩
  cases h

theorem rank_discrete (n : ℕ) : IsDiscrete (M.rank n) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨_, M.isOpen_node u,
    inter_eq_self_of_subset_left (singleton_subset_iff.mpr ⟨u, hu, rfl⟩)⟩

theorem compact_countable (C : Set M.Space) (hc : IsCompact C) : C.Countable := by
  have ht := (hc.inter_right M.isClosed_tips).finite
    (M.isDiscrete_tips.mono inter_subset_right)
  have hn (n : ℕ) := (hc.inter_right (M.rank_clopen n).1).finite
    ((M.rank_discrete n).mono inter_subset_right)
  refine (ht.countable.union (countable_iUnion fun n ↦ (hn n).countable)).mono ?_
  rintro (x | u) hp
  · exact Or.inl ⟨hp, M.tip_mem_tips x⟩
  exact Or.inr (mem_iUnion.mpr ⟨u.n, hp, u, rfl, rfl⟩)

end TopologyByExample.TransversalFans.Data
