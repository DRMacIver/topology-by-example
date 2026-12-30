/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.ChoquetTrace
import all TopologyByExample.Theorems.PointGames
import Mathlib.Tactic.TypeStar

/-!
# Starting a new strong Choquet game at each move

At the current turn take the intersection of the finitely many
replies, one from the game started at each previous mark and
one from the game starting at the current mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

variable {X : Type*} [TopologicalSpace X] (V : X → Strategy X)

/-- The games started at all possible earlier turns, including the present turn. -/
def simultaneous : Strategy X
  | 0, t, p => V p.1 0 t p
  | n + 1, t, p => V (t 0).1 (n + 1) t p ∩ simultaneous n (t ∘ Fin.succ) p

/-- Playing legal strategies simultaneously is legal. -/
theorem legal (h : ∀ x, Legal (V x)) : Legal (simultaneous V) := by
  intro n
  induction n with
  | zero => exact fun t p hp ↦ h _ _ t p hp
  | succ n ih =>
    intro t p hp
    exact ⟨inter_mem (h _ _ t p hp).1 (ih _ p hp).1, inter_subset_left.trans (h _ _ t p hp).2⟩

omit [TopologicalSpace X] in
/-- The simultaneous reply lies inside the reply of the game started at turn `i`. -/
theorem start (i : ℕ) (p : ℕ → Mark X) (n : ℕ) :
    simultaneous V (n + i) (past p (n + i)) (p (n + i)) ⊆
      V (p i).1 n (past (fun k ↦ p (k + i)) n) (p (n + i)) := by
  induction i generalizing p with
  | zero =>
    cases n
    · exact Subset.rfl
    exact inter_subset_left
  | succ i ih =>
    exact inter_subset_right.trans (ih (fun k ↦ p (k + 1)))

omit [TopologicalSpace X] in
/-- A play following the simultaneous strategy follows the game started at turn `i`. -/
theorem tail {p : ℕ → Mark X} (h : Follows (simultaneous V) p) (i : ℕ) :
    Follows (V (p i).1) (fun n ↦ p (n + i)) := by
  intro n
  beta_reduce
  rw [show n + 1 + i = n + i + 1 by omega]
  exact (h (n + i)).trans (start V i p n)

end Choquet

end TopologyByExample.BranchHedgehog
