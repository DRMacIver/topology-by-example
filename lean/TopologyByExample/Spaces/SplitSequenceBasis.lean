/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceCover

/-!
# Order-two covers give a base

Use all the constant cutoffs. Each site eventually belongs only
to its own singleton, and each level has order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TopologicalSpace

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- The cover with all cutoffs equal to k. -/
def stage (k : ℕ) := M.complete (fun _ ↦ k) (fun _ ↦ k)

/-- A base in the case of discrete fibres. -/
def layers := ⋃ k, M.stage k

theorem late (u : X × ℕ) (a : F) {k : ℕ} (hk : u.2 < k) :
    {V ∈ M.stage k | site u a ∈ V} = {{site u a}} := by
  have h : site u a ∉ ⋃₀ (M.rows (fun _ ↦ k) ∪ M.rays (fun _ ↦ k)) := by
    rintro ⟨_, (⟨x, rfl⟩ | ⟨d, rfl⟩), hp⟩
    · exact hk.not_ge hp.2
    exact hk.not_ge hp.2.1
  apply Subset.antisymm
  · rintro _ ⟨(hv | ⟨p, _, rfl⟩), hp⟩
    · exact (h ⟨_, hv, hp⟩).elim
    rw [mem_singleton_iff.mp hp]
    exact rfl
  exact singleton_subset_iff.mpr ⟨Or.inr (mem_image_of_mem _ h), rfl⟩

theorem layers_basis [DiscreteTopology F] : IsTopologicalBasis M.layers := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro V h
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    exact M.complete_open _ _ _ hk
  rintro (x | d | ⟨u, a⟩) V hp hv
  · obtain ⟨k, hk⟩ := row_of_open hv hp
    exact ⟨_, mem_iUnion.mpr ⟨k, Or.inl (Or.inl (mem_range_self x))⟩, rfl, hk⟩
  · obtain ⟨k, hk⟩ := ray_of_open hv hp
    exact ⟨_, mem_iUnion.mpr ⟨k, Or.inl (Or.inr (mem_range_self d))⟩, rfl, hk⟩
  have hs : {site u a} ∈ {W ∈ M.stage (u.2 + 1) | site u a ∈ W} := by
    rw [M.late u a (Nat.lt_succ_self _)]
    exact rfl
  exact ⟨_, mem_iUnion.mpr ⟨_, hs.1⟩, hs.2, singleton_subset_iff.mpr hp⟩

variable {M}

theorem SeparatePatches.stage (h : M.SeparatePatches) (p : M.Space) (k : ℕ) :
    {V ∈ M.stage k | p ∈ V}.Finite := by
  obtain ⟨V, W, hs⟩ := M.order_two (fun _ ↦ k) (fun _ ↦ k) h p
  exact ((finite_singleton W).insert V).subset hs

theorem SeparatePatches.point_countable (h : M.SeparatePatches) (p : M.Space) :
    {V ∈ M.layers | p ∈ V}.Countable := by
  refine (countable_iUnion fun k ↦ (h.stage p k).countable).mono ?_
  rintro V ⟨hv, hp⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨k, hk, hp⟩

end TopologyByExample.SplitSequences.Data
