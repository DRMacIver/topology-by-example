/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.Counterexample
public import TopologyByExample.Forcing.Cichon.Category.Codes

/-!
# Reading the counterexample one coordinate at a time

The search for each extension and each jump is represented by a countable
Boolean computation. The first i+1 stages therefore supply a name for the
ith coordinate of the counterexample.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point Preparation

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem blocks_named (f : RealName B) : Code.Named (fun w => blocks (real w f)) := by
  intro n s
  refine Represented.some fun i => (Represented.const _).conj ?_
  exact (readable_capacity (f := fun w => real w f) (fun j => readable_read (f j)) i).test
    fun m => ∀ j, i ≤ j → j < m → ∃ h : j < s.length, s[j] = 0

theorem readable_extend (c : MeagreCode B) (n i : ℕ) :
    Readable (fun w => extend (c.atPoint w) n i) :=
  readable_select (p := fun w t => (unpack Word i ++ List.replicate n 1) <+: t ∧
    c.atPoint w n t) fun t => (Represented.const _).conj (c.represented n t)

theorem readable_demand (c : MeagreCode B) (n : ℕ) :
    Readable (fun w => demand (c.atPoint w) n) :=
  readable_sup (f := fun w i => (extend (c.atPoint w) n i).length)
    (fun i => (readable_extend c n i).map List.length) _

theorem readable_jump (c : MeagreCode B) (f : RealName B) (k : ℕ) (s : Word) :
    Readable (fun w => jump (c.atPoint w) (real w f) k s) :=
  Readable.first (p := fun w n => k ≤ n ∧ pack s ≤ n ∧ demand (c.atPoint w) n < real w f n)
    fun n => ((readable_demand c n).pair (readable_read (f n))).test
      fun p => k ≤ n ∧ pack s ≤ n ∧ p.1 < p.2

theorem readable_step (c : MeagreCode B) (f : RealName B) (k : ℕ) (s : Word) :
    Readable (fun w => step (c.atPoint w) (real w f) k s) :=
  ((readable_jump c f k s).bind (fun n w => extend (c.atPoint w) n (pack s))
    fun n => readable_extend c n (pack s)).map fun t => t ++ [1]

theorem readable_walk (c : MeagreCode B) (f : RealName B) (k : ℕ) :
    Readable (fun w => walk (c.atPoint w) (real w f) k) := by
  induction k with
  | zero => exact Readable.const _
  | succ k ih =>
    exact ih.bind (fun s w => step (c.atPoint w) (real w f) k s) (readable_step c f k)

theorem readable_counter (c : MeagreCode B) (f : RealName B) (i : ℕ) :
    Readable (fun w => counter (c.atPoint w) (real w f) i) :=
  (readable_walk c f (i + 1)).map fun s => s.getD i 0

end TopologyByExample.Forcing.BooleanCategory.Order
