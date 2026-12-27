/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBasis
public import TopologyByExample.Theorems.PointGames

/-!
# A winning response in the strong Choquet game

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- In inning n, answer by a class that fixes every letter of level
below n. The resulting plays eventually freeze each position. -/
theorem choquet (A : Set Branch) : StronglyChoquetSpace (Space A) := by
  let R := fun (n : ℕ) (x : Space A) (_ V : Set (Space A)) ↦
    ∃ (N : ℕ) (F : Set A), n ≤ N ∧ V = {y | Space.agree N F x y}
  refine StronglyChoquetSpace.tactic R ?_ ?_
  · intro n x U h
    obtain ⟨M, F, hf, he⟩ := Space.basis.mp h
    have hc := Space.clopen x (max n M) hf
    exact ⟨_, hc.isOpen.mem_nhds (Space.agree.refl _ _ _),
      fun _ h ↦ he _ (Space.agree.mono h (le_max_right _ _) subset_rfl),
      _, _, le_max_left _ _, rfl⟩
  intro x U hu ha hv
  have plays (m n : ℕ) (hm : m < n) : Space.agree m ∅ (x m) (x n) := by
    obtain ⟨V, _, _, ⟨N, F, hN, rfl⟩, hs⟩ := hv m
    exact Space.agree.mono (hs (ha hm (mem_of_mem_nhds (hu n)))) hN (empty_subset _)
  let cutoff (j : ℕ) := ((x 0).coord j).level + 1
  have fixed (j m : ℕ) (h : cutoff j < m) : (x (cutoff j)).coord j = (x m).coord j := by
    refine Space.freeze (plays _ _ h) _ ?_
    rw [← (plays 0 (cutoff j) (Nat.succ_pos _) j).1]
    exact Nat.lt_succ_self _
  let y : Space A := UniformFun.ofFun (fun j ↦ (x (cutoff j)).coord j)
  refine ⟨y, fun n ↦ ?_⟩
  obtain ⟨V, _, hs, ⟨N, F, _, rfl⟩, he⟩ := hv n
  apply hs
  intro j
  let m := max n (cutoff j) + 1
  have h : Space.agree N F (x n) (x m) :=
    he (ha (show n + 1 ≤ m from Nat.succ_le_succ (le_max_left _ _)) (mem_of_mem_nhds (hu m)))
  have hy : y.coord j = (x m).coord j := fixed j _ (Nat.lt_succ_of_le (le_max_right _ _))
  rw [hy]
  exact h j

end TopologyByExample.BranchBox
