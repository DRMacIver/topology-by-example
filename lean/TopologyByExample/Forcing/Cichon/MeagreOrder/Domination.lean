/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Read

/-!
# Eventual domination at points of a complete Boolean algebra

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Preparation Point

/-- The second function eventually dominates the first. -/
def Dom (f g : ℕ → ℕ) : Prop := ∃ N, ∀ n ≥ N, f n ≤ g n

variable {B : Type u} [CompleteBooleanAlgebra B]

private theorem le_rep (x y : NatName B) :
    Rep (NatName.test (· ≤ ·) x y) (fun w => read w x ≤ read w y) := by
  refine (Rep.iSup fun i => Rep.iSup fun j => Rep.iSup fun _ : i ≤ j =>
    (read_rep x i).inf (read_rep y j)).iff ?_
  intro w
  constructor
  · rintro ⟨i, j, hij, rfl, rfl⟩
    exact hij
  · exact fun h => ⟨_, _, h, rfl, rfl⟩

theorem dom_rep (x y : RealName B) :
    Rep (rel 2 x y) (fun w => Dom (real w x) (real w y)) :=
  Rep.iSup fun N : ℕ => Rep.iInf fun n : ℕ => Rep.iInf fun _ : N ≤ n =>
    le_rep (x n) (y n)

end TopologyByExample.Forcing.BooleanCategory.Order
