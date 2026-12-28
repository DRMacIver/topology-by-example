/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Binary choices in a game with finite histories

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {Y : Type}

/-- Responses to the finite history and next binary choice. -/
abbrev Choices (Y : Type) := (n : ℕ) → (Fin n → Y) → Bool → Y

/-- The play along a fixed infinite branch. -/
def play (f : Choices Y) (c : ℕ → Bool) : ℕ → Y :=
  Nat.lt_wfRel.wf.fix fun n a ↦ f n (fun i ↦ a i i.isLt) (c n)

theorem play_eq (f : Choices Y) (c : ℕ → Bool) (n : ℕ) :
    play f c n = f n (past (play f c) n) (c n) :=
  WellFounded.fix_eq _ _ _

theorem common (f : Choices Y) {c d : ℕ → Bool} (n : ℕ)
    (h : ∀ m < n, c m = d m) : past (play f c) n = past (play f d) n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    funext i
    change play f c i = play f d i
    rw [play_eq, play_eq f d, ih i i.isLt (fun m hm ↦ h m (hm.trans i.isLt)), h i i.isLt]

/-- Every finite history arises on the branch obtained by filling its tail with zeroes. -/
theorem finite_histories (f : Choices Y) (n : ℕ) :
    (range fun c ↦ past (play f c) n).Countable := by
  let ext (b : Fin n → Bool) (i : ℕ) := if h : i < n then b ⟨i, h⟩ else false
  apply (countable_range (fun b ↦ past (play f (ext b)) n)).mono
  rintro _ ⟨c, rfl⟩
  refine ⟨past c n, common f n fun m hm ↦ ?_⟩
  simp [ext, hm, past]

theorem first_split (f : Choices Y) {c d : ℕ → Bool} (h : c ≠ d) :
    ∃ n, c n ≠ d n ∧ past (play f c) n = past (play f d) n := by
  classical
  have hne : ∃ n, c n ≠ d n := Function.ne_iff.mp h
  exact ⟨Nat.find hne, Nat.find_spec hne, common _ _ fun _ hm ↦
    not_not.mp (Nat.find_min hne hm)⟩

end TopologyByExample.NarrowP
