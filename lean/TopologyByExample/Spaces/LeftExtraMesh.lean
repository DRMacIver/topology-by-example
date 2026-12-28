/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionBarriers

/-!
# A permitted deletion containing a finite selection in each window

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open TopologyByExample.LeftDeletion.Dyadic

theorem hole_selections (I : Rule) (S : ℕ → Finset ℝ)
    (hs : ∀ n, (↑(S n) : Set ℝ) ⊆ window 0 n) :
    ∃ B, Hole I 0 B ∧ ∀ n, (↑(S n) : Set ℝ) ⊆ B := by
  classical
  obtain ⟨M⟩ := mesh_exists
  let N : Mesh :=
    { M with
      grid := fun n ↦ M.grid n ∪ S n
      mem := fun n t ht ↦ Finset.mem_union_left _ (M.mem n t ht) }
  refine ⟨_, N.block_hole I 0 (-2), fun n y hy ↦ ?_⟩
  have h := hs n hy
  have ht := radius_anti.antitone (Nat.zero_le n)
  have h₁ : 0 - radius n ≤ y := h.1
  have hz : radius 0 = 1 := by simp [radius]
  exact ⟨by linarith, n, Finset.mem_union_right _ hy, h⟩

end TopologyByExample.LeftDeletion.Line
