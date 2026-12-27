/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Samples
public import TopologyByExample.Forcing.Cichon.Localization.ReadReal

/-!
# Equality and eventual difference on names

Countable Boolean operations suffice to evaluate these two relations at
points of the algebra satisfying the corresponding requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Point

open Preparation Filter

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem read_rep (x : NatName B) (i : ℕ) : Rep (x.val i) (fun w => read w x = i) :=
  (eventually_read x).mono fun _ h => h i

theorem realEq_rep (x y : RealName B) :
    Rep (realEq x y) (fun w => real w x = real w y) := by
  refine (Rep.iInf fun n => Rep.iSup fun j =>
    (read_rep (x n) j).inf (read_rep (y n) j)).iff ?_
  intro w
  simp only [funext_iff, real, exists_eq_left, eq_comm]

private theorem ne_rep (x y : NatName B) :
    Rep (NatName.test (· ≠ ·) x y) (fun w => read w x ≠ read w y) := by
  refine (Rep.iSup fun i => Rep.iSup fun j => Rep.iSup fun _ : i ≠ j =>
    (read_rep x i).inf (read_rep y j)).iff ?_
  intro w
  constructor
  · rintro ⟨i, j, hij, rfl, rfl⟩
    exact hij
  · exact fun h => ⟨_, _, h, rfl, rfl⟩

/-- Infinitely many agreements. -/
def Agrees (x y : ℕ → ℕ) : Prop := ∀ N, ∃ n ≥ N, x n = y n

theorem rel_three_rep (x y : RealName B) :
    Rep (rel 3 x y) (fun w => ¬ Agrees (real w x) (real w y)) := by
  refine (Rep.iSup fun N : ℕ => Rep.iInf fun n : ℕ => Rep.iInf fun _ : N ≤ n =>
    ne_rep (x n) (y n)).iff ?_
  intro w
  unfold Agrees real
  push Not
  rfl

end TopologyByExample.Forcing.Point
