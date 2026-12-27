/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSequence

/-!
# A nowhere dense union of frontiers

Take shrinking neighbourhoods whose frontiers miss the
centre. Their union can accumulate only there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PerfectSpace X] [PolishSpace X]

theorem shells (x : X) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, x ∈ V n) ∧
      (∀ y, (∀ n, y ∈ V n) → y = x) ∧ IsNowhereDense (⋃ n, frontier (V n)) := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  choose C hc hcl hs using fun n ↦ exists_mem_nhds_isClosed_subset (hu.mem n)
  let V n := interior (C n)
  have ho (n) : IsOpen (V n) := isOpen_interior
  have hv (n) : V n ⊆ U n := interior_subset.trans (hs n)
  refine ⟨V, ho, fun n ↦ mem_interior_iff_mem_nhds.mpr (hc n), ?_, ?_⟩
  · intro y hy
    by_contra h
    obtain ⟨n, hn⟩ := hu.mem_iff.mp (isOpen_compl_singleton.mem_nhds
      (show x ∈ {y}ᶜ from Ne.symm h))
    exact hn (hv n (hy n)) rfl
  let E := ⋃ n, frontier (V n)
  have hm : IsMeagre E := by
    refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
    rw [isClosed_frontier.isNowhereDense_iff, ← frontier_compl]
    exact interior_frontier (ho n).isClosed_compl
  have he : closure E ⊆ insert x E := by
    refine limits hu (fun n ↦ isClosed_frontier) fun n ↦ ?_
    exact frontier_subset_closure.trans
      ((closure_minimal interior_subset (hcl n)).trans (hs n))
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  obtain ⟨z, hz, hzx⟩ := (dense_compl_singleton x).inter_open_nonempty _
    isOpen_interior ⟨y, hy⟩
  refine not_isMeagre_of_isOpen (isOpen_interior.sdiff isClosed_singleton)
    ⟨z, hz, hzx⟩ (hm.mono ?_)
  exact fun _ h ↦ (he (interior_subset h.1)).resolve_left h.2

end TopologyByExample.ThinDeletion
