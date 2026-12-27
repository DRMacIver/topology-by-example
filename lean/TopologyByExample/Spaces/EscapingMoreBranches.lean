/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreSplits
public import TopologyByExample.Spaces.EscapingTraceDiagonal

/-!
# Basic trees avoiding countable lists of points

At depth n + 1 all the closures miss point n. Each branch is represented
by at least one support and an ultrafilter concentrating along the branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter

variable {X : Type} [TopologicalSpace X] [T2Space X] [PerfectSpace X] [Nonempty X]
  (M : Data X) (x : ℕ → X)

/-- Nonempty basic open sets along a branch indexed by a binary sequence. -/
def branch (b : ℕ → Bool) : ℕ → M.Node
  | 0 => Classical.choice M.has_node
  | n + 1 => (M.split_node (x n) (branch b n)).choose (b n)

theorem finite_level (n : ℕ) : (range fun b ↦ M.branch x b n).Finite := by
  induction n with
  | zero =>
    exact (finite_singleton (Classical.choice M.has_node)).subset
      (range_subset_iff.mpr fun _ ↦ rfl)
  | succ n ih =>
    let f (p : M.Node × Bool) := (M.split_node (x n) p.1).choose p.2
    refine ((ih.prod (finite_univ (α := Bool))).image f).subset ?_
    rintro _ ⟨b, rfl⟩
    exact ⟨(M.branch x b n, b n), ⟨mem_range_self b, mem_univ _⟩, rfl⟩

theorem avoids_level (n : ℕ) (b : ℕ → Bool) :
    x n ∉ closure (M.branch x b (n + 1)).val.val :=
  ((M.split_node (x n) (M.branch x b n)).choose_spec.1 (b n)).2

theorem branch_support (b : ℕ → Bool) :
    ∃ i, (M.support i).Infinite ∧ ∀ n, (M.branch x b n).val.val ∈ M.point i := by
  have ha : Antitone (fun n ↦ (M.branch x b n).val.val) :=
    antitone_nat_of_succ_le fun n ↦
      ((M.split_node (x n) (M.branch x b n)).choose_spec.1 (b n)).1
  refine M.diagonal (fun n ↦ (M.branch x b n).val) fun k ↦ ?_
  obtain ⟨y, hy⟩ := (M.branch x b k).property
  exact ⟨y, fun _ hn ↦ ha hn hy⟩

theorem branch_escape (hx : Function.Surjective x) (b : ℕ → Bool) :
    ∃ a : Subtype M.Escapes, ∀ n, (M.branch x b n).val.val ∈ M.point a.val := by
  obtain ⟨i, hi, he⟩ := M.branch_support x b
  refine ⟨⟨i, hi, ?_⟩, he⟩
  rintro ⟨y, hy⟩
  obtain ⟨n, rfl⟩ := hx y
  exact M.avoids_level x n b (mem_closure_of_tendsto hy (he (n + 1)))

end TopologyByExample.EscapingTraces.Data
