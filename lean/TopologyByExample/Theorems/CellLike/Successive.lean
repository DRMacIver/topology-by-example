/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Syzygy

/-!
# Successive syzygies of a class

Iterate the free cover construction and record the degree bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Adams

open Syzygy

/-- The recursive sequence of free terms. -/
def term (m : ℕ) : ℕ → Syzygy
  | 0 => first m
  | i + 1 => (term m i).next

theorem term_zero (m : ℕ) : term m 0 = first m := rfl

theorem term_succ (m i : ℕ) : term m (i + 1) = (term m i).next := rfl

theorem starts_next (m i : ℕ) : (term m i).rel.cover.Starts (m + i + 1) := by
  induction i with
  | zero =>
    rw [term_zero]
    apply Stable.cover_starts
    exact fun _ h ↦ Stable.trunc_below _ h
  | succ i ih =>
    rw [term_succ, Nat.add_succ]
    exact advance ih

theorem starts_term (m i : ℕ) : (term m i).free.Starts (m + i) := by
  cases i with
  | zero => rw [term_zero]; exact fun _ ↦ le_rfl
  | succ i =>
    rw [term_succ, Nat.add_succ]
    exact starts_next m i

/-- A link between successive terms. -/
def arrow (m i : ℕ) : (term m i).Link (term m (i + 1)) := by
  rw [term_succ]
  exact (term m i).link

end Adams

end TopologyByExample.CellLike
