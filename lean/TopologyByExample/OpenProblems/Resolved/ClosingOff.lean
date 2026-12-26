/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Data.Set.Card.Arithmetic

/-!
# Closing off a set under operations

If a set has at most `τ` elements and is closed under a binary operation all of whose values are
sets with at most `τ` elements, the closure has at most `τ` elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosingOff

universe u

variable {A : Type u} (A₀ : Set A) (op : A → A → Set A)

/-- The elements obtained from `A₀` by the operation. -/
inductive Gen : A → Prop
  /-- The initial elements. -/
  | base {a : A} (h : a ∈ A₀) : Gen a
  /-- The values of the operation. -/
  | step {a b c : A} (ha : Gen a) (hb : Gen b) (h : c ∈ op a b) : Gen c

/-- The stages of the construction. -/
def stage : ℕ → Set A
  | 0 => A₀
  | n + 1 => stage n ∪ ⋃ p : stage n × stage n, op p.1 p.2

theorem stage_mono : Monotone (stage A₀ op) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left

theorem mk_gen_le {τ : Cardinal.{u}} (hτ : ℵ₀ ≤ τ) (h₀ : #A₀ ≤ τ) (h : ∀ a b, #(op a b) ≤ τ) :
    #{a | Gen A₀ op a} ≤ τ := by
  have h1 : ∀ n, #(stage A₀ op n) ≤ τ := by
    intro n
    induction n with
    | zero => exact h₀
    | succ n ih =>
      refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hτ ih ?_)
      refine (Cardinal.mk_iUnion_le _).trans ?_
      refine (mul_le_mul' (?_ : _ ≤ τ) (ciSup_le' fun p ↦ h _ _)).trans
        (Cardinal.mul_eq_self hτ).le
      rw [Cardinal.mk_prod]
      simp only [Cardinal.lift_id]
      exact (mul_le_mul' ih ih).trans (Cardinal.mul_eq_self hτ).le
  have h2 : {a | Gen A₀ op a} ⊆ ⋃ n : ULift.{u} ℕ, stage A₀ op n.down := by
    intro a ha
    induction ha with
    | base h => exact mem_iUnion.2 ⟨⟨0⟩, h⟩
    | step _ _ h iha ihb =>
      obtain ⟨⟨n⟩, hn⟩ := mem_iUnion.1 iha
      obtain ⟨⟨m⟩, hm⟩ := mem_iUnion.1 ihb
      refine mem_iUnion.2 ⟨⟨max n m + 1⟩, .inr (mem_iUnion.2 ⟨(⟨_, ?_⟩, ⟨_, ?_⟩), h⟩)⟩
      · exact stage_mono A₀ op (le_max_left n m) hn
      · exact stage_mono A₀ op (le_max_right n m) hm
  refine (Cardinal.mk_le_mk_of_subset h2).trans ((Cardinal.mk_iUnion_le _).trans ?_)
  refine (mul_le_mul' (?_ : _ ≤ τ) (ciSup_le' fun n ↦ h1 _)).trans (Cardinal.mul_eq_self hτ).le
  rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  exact hτ

end TopologyByExample.OpenProblems.Resolved.ClosingOff
