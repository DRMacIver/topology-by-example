/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreBranches

/-!
# Separating an entire level of the basic tree

Disjoint siblings distinguish the ultrafilters. The finite union of
closures at one level supplies a patch avoiding all branch limits at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter Space

variable {X : Type} [TopologicalSpace X] [T2Space X] [PerfectSpace X] [Nonempty X]
  (M : Data X) (x : ℕ → X)

theorem branch_unique {i : M.Index} {b c : ℕ → Bool}
    (hb : ∀ n, (M.branch x b n).val.val ∈ M.point i)
    (hc : ∀ n, (M.branch x c n).val.val ∈ M.point i) : b = c := by
  let f (n : ℕ) (a : M.Node) := (M.split_node (x n) a).choose
  have step (n : ℕ) (he : M.branch x b n = M.branch x c n) : b n = c n := by
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem (hb (n + 1)) (hc (n + 1)))
    change y ∈ (f n (M.branch x b n) (b n)).val.val at hy
    change y ∈ (f n (M.branch x c n) (c n)).val.val at hy'
    rw [he] at hy
    have hd := (M.split_node (x n) (M.branch x c n)).choose_spec.2
    cases h : b n <;> cases h' : c n
    · rfl
    · rw [h] at hy
      rw [h'] at hy'
      exact (disjoint_left.mp hd hy hy').elim
    · rw [h] at hy
      rw [h'] at hy'
      exact (disjoint_left.mp hd hy' hy).elim
    rfl
  funext n
  apply step
  induction n with
  | zero => rfl
  | succ n ih =>
    change f n (M.branch x b n) (b n) = f n (M.branch x c n) (c n)
    rw [ih, step n ih]

theorem avoid_branches (n : ℕ) :
    ∃ j : M.core.base, x n ∈ j.val ∧ ∀ b, Disjoint j.val
      (M.branch x b (n + 1)).val.val := by
  let L := range fun b ↦ M.branch x b (n + 1)
  let F := ⋃ a ∈ L, closure a.val.val
  have hf : IsClosed F :=
    (M.finite_level x (n + 1)).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hx : x n ∈ Fᶜ := by
    intro hn
    obtain ⟨_, ⟨b, rfl⟩, hb⟩ := mem_iUnion₂.mp hn
    exact M.avoids_level x n b hb
  obtain ⟨V, hv, hp, hs⟩ := M.core.basis.exists_subset_of_mem_open hx hf.isOpen_compl
  refine ⟨⟨V, hv⟩, hp, fun b ↦ disjoint_left.mpr ?_⟩
  intro z hz hz'
  exact hs hz (mem_iUnion₂.mpr ⟨_, mem_range_self b, subset_closure hz'⟩)

theorem branch_closed (hx : Function.Surjective x) {a : (ℕ → Bool) → Subtype M.Escapes}
    (ha : ∀ b n, (M.branch x b n).val.val ∈ M.point (a b).val) :
    IsClosed (range fun b ↦ (limit (a b) : M.Space)) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro y _
    obtain ⟨n, rfl⟩ := hx y
    obtain ⟨j, hj, hd⟩ := M.avoid_branches x n
    refine ⟨j, 0, hj, ?_⟩
    rintro _ hp ⟨b, rfl⟩
    obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem (limit_patch.mp hp) (ha b (n + 1)))
    exact disjoint_left.mp (hd b) hz hz'
  intro i hi
  refine ⟨0, ?_⟩
  rintro _ hp ⟨b, rfl⟩
  exact hi ⟨b, congrArg limit (limit_tail.mp hp)⟩

end TopologyByExample.EscapingTraces.Data
