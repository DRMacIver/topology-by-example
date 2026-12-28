/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Tests
import TopologyByExample.Spaces.HoehnCopies.Split
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith

/-!
# A binary tree of plane drawings

Finitely many drawings occur at each level. We can therefore split them
at once using a common bonding map, chosen after fixing the error budget
at this level. The inverse system is independent of the infinite address.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

variable {n : ℕ}

/-- Compatibility between two successive levels. -/
structure Next (A : Stage n) (k : ℕ) (B : Stage (n + 1)) : Prop where
  /-- The distance test remembers the previous level. -/
  test : B.test = A.test.step k
  /-- Reserve at most half of the parent's error budget. -/
  half : B.radius ≤ A.radius / 2
  /-- Use the remaining half to approximate the parent drawing. -/
  close : ∀ a x, dist ((B.chart a).draw x) ((A.chart (parent a)).draw (fold k x)) <
    A.radius / 2

namespace Stage

theorem first : Nonempty (Stage 0) := by
  have hf : Separate (fun _ : Code 0 ↦ Chart.start) :=
    fun _ _ _ _ _ ↦ Subsingleton.elim _ _
  obtain ⟨A, _⟩ := make hf Test.start (mesh_pos 0)
  exact ⟨A⟩

private theorem separate_children (A : Stage n) (k : ℕ) (F : Code n → Bool → Chart)
    (hf : ∀ i b x, dist ((F i b).draw x) ((A.chart i).draw (fold k x)) < A.radius / 2)
    (hd : ∀ i x y, (F i false).draw x ≠ (F i true).draw y) :
    Separate (fun a : Code (n + 1) ↦ F (parent a) (bit a)) := by
  intro a b x y he
  dsimp only at he
  have hx := hf (parent a) (bit a) x
  have hy := hf (parent b) (bit b) y
  rw [dist_comm, he] at hx
  have h : parent a = parent b := (A.control _ _ (fold k x) (fold k y)
    ((dist_triangle _ _ _).trans ((add_le_add hx.le hy.le).trans (by linarith [A.pos])))).1
  refine code_eq h ?_
  rw [h] at he
  cases h₁ : bit a <;> cases h₂ : bit b <;> try rfl
  · rw [h₁, h₂] at he
    exact absurd he (hd _ x y)
  · rw [h₁, h₂] at he
    exact absurd he.symm (hd _ y x)

/-- Simultaneous refinement by two new charts for each old one. -/
theorem refine (A : Stage n) : ∃ k, ∃ B : Stage (n + 1), Next A k B := by
  choose N hN using fun i ↦ (A.chart i).split (half_pos A.pos)
  let k := Finset.univ.sup N
  choose F hf hd using fun i ↦ hN i k (Finset.le_sup (f := N) (Finset.mem_univ i))
  obtain ⟨B, hb, ht, hr⟩ := make (A.separate_children k F hf hd) (A.test.step k)
    (half_pos A.pos)
  refine ⟨k, B, ht, hr, fun a x ↦ ?_⟩
  rw [hb]
  exact hf _ _ _

end Stage

/-- A single sequence of folds approximated along every branch of the binary tree. -/
structure Tower where
  /-- Simultaneous approximations at the given depth. -/
  stage : ∀ n, Stage n
  /-- Common choice of fold for the next level. -/
  pick : ℕ → ℕ
  /-- Successive approximations are compatible. -/
  next : ∀ n, Next (stage n) (pick n) (stage (n + 1))

theorem tower_exists : Nonempty Tower := by
  choose k G h using fun (n : ℕ) (A : Stage n) ↦ A.refine
  let S : ∀ n, Stage n := Nat.rec (Classical.choice Stage.first) G
  exact ⟨S, fun n ↦ k n (S n), fun n ↦ h n (S n)⟩

end TopologyByExample.HoehnCopies
