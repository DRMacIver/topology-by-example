/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionHereditary
public import TopologyByExample.Spaces.LeftDeletionSequences
public import TopologyByExample.Theorems.Networks

/-!
# Left deletion lines have no countable network

A simultaneous choice outside all the left endpoints of a proposed
network permits one countable convergent deletion to defeat it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

theorem not_network (I : Rule) : ¬CountableNetwork (Line I) := by
  intro h
  obtain ⟨N, hc, hn⟩ := h.out
  obtain ⟨V, hv, -⟩ := hn ⟨0⟩ univ isOpen_univ (mem_univ _)
  obtain ⟨A, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  let E (n : ℕ) := endpoints ((fun y : Line I ↦ -y.val) '' A n)
  have ht : (⋃ n, E n).Countable := countable_iUnion fun _ ↦ endpoints_countable _
  obtain ⟨r, -, hr⟩ := not_subset.mp (show ¬univ ⊆ ⋃ n, E n from
    fun hs ↦ not_countable_univ (ht.mono hs))
  let x : Line I := ⟨-r⟩
  have he : -x.val = r := neg_neg _
  obtain ⟨a, -, ha, hlim⟩ := exists_seq_strictMono_tendsto x.val
  have hs (n : ℕ) : ∃ u : ℝ, a n ≤ u ∧ u < x.val ∧ (x ∈ A n → (⟨u⟩ : Line I) ∈ A n) := by
    by_cases hm : x ∈ A n
    · by_contra! hl
      apply hr
      apply mem_iUnion.mpr
      refine ⟨n, ⟨x, hm, he⟩, -a n, he ▸ neg_lt_neg (ha n), ?_⟩
      rintro _ ⟨y, hy, rfl⟩ hy'
      have he' : -x.val < -y.val := he.symm ▸ hy'
      exact neg_le_neg (le_of_not_ge fun hyx ↦ (hl y.val hyx (neg_lt_neg_iff.mp he')).2 hy)
    exact ⟨a n, le_rfl, ha n, fun he' ↦ (hm he').elim⟩
  choose u hu hu' hm using hs
  have hf := sequence_hole I hu'
    (tendsto_of_tendsto_of_tendsto_of_le_of_le hlim tendsto_const_nhds hu
      (fun n ↦ (hu' n).le))
  obtain ⟨_, ⟨n, rfl⟩, hx, hsub⟩ := hn x _ (basic isOpen_univ hf)
    (show x ∈ val ⁻¹' (univ \ range u) from ⟨mem_univ _, hf.avoids⟩)
  exact (hsub (hm n hx)).2 (mem_range_self n)

end Line

end TopologyByExample.LeftDeletion
