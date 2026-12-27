/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchNodes
public import TopologyByExample.Spaces.RankedPTopology

/-!
# Restriction to a smaller alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} {S : Set I} {x : ℕ → I} {n : ℕ}

theorem cut_over (x : ℕ → I) (S : Set I) (n : ℕ) :
    ∃ m, seg x m ∈ over S ∧ Agree (cut x n) (cut x m) (over S) := by
  classical
  let F := (Finset.range (n + 1)).filter fun i ↦ seg x i ∈ over S
  have hn : F.Nonempty := ⟨0, Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.succ_pos _), fun i ↦ Fin.elim0 i⟩⟩
  let m := F.max' hn
  obtain ⟨hm, h⟩ := Finset.mem_filter.mp (Finset.max'_mem F hn)
  have hmn : m ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hm)
  refine ⟨m, h, fun t ht ↦ ⟨?_, fun h ↦ image_mono (Iic_subset_Iic.mpr hmn) h⟩⟩
  rintro ⟨i, hi, rfl⟩
  have hf : i ∈ F := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hi), ht⟩
  exact ⟨i, Finset.le_max' F i hf, rfl⟩

/-- From the first escaped letter onwards no prefix is tested. -/
theorem escaped (h : x n ∉ S) : Agree (path x) (cut x n) (over S) := by
  intro t ht
  constructor
  · rintro ⟨m, rfl⟩
    exact ⟨m, le_of_not_gt fun hn ↦ h (ht ⟨n, hn⟩), rfl⟩
  exact fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩

variable [Nonempty I]

/-- Extend a finite node arbitrarily. -/
def extend (t : Node I) (n : ℕ) := if h : n < t.1 then t.2 ⟨n, h⟩ else Classical.arbitrary I

/-- All finite prefixes of a node, including the node itself. -/
def initial (t : Node I) := cut (extend t) t.1

theorem initial_seg (x : ℕ → I) (n : ℕ) : initial (seg x n) = cut x n := by
  apply Set.image_congr
  intro m hm
  apply seg_eq.mpr
  intro i hi
  exact dite_eq_left (hi.trans_le (show m ≤ n from hm))

theorem mem_initial (t : Node I) : t ∈ initial t := by
  refine ⟨t.1, self_mem_Iic, ?_⟩
  exact congrArg (Sigma.mk t.1) (funext fun i ↦ dite_eq_left i.isLt)

theorem initial_finite (t : Node I) : (initial t).Finite := cut_finite _ _

/-- Finite and selected infinite initial chains. -/
def chains (B : Set (ℕ → I)) := range (initial (I := I)) ∪ path '' B

theorem restrict_chains {B : Set (ℕ → I)} {A : Set (Node I)} (ha : A ∈ chains B) (S : Set I) :
    (∃ t ∈ over S, Agree A (initial t) (over S)) ∨
    ∃ x ∈ B, range x ⊆ S ∧ A = path x := by
  rcases ha with ⟨t, rfl⟩ | ⟨x, hx, rfl⟩
  · obtain ⟨m, hm, h⟩ := cut_over (extend t) S t.1
    exact Or.inl ⟨_, hm, by rw [initial_seg]; exact h⟩
  by_cases he : range x ⊆ S
  · exact Or.inr ⟨x, hx, he, rfl⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := Set.not_subset.mp he
  obtain ⟨m, hm, h⟩ := cut_over x S n
  exact Or.inl ⟨_, hm, by rw [initial_seg]; exact (escaped hn).trans h⟩

end TopologyByExample.ThinBranch
