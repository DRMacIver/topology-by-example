/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.MarkovFree
public import Mathlib.Tactic.DeriveCountable

/-!
# Finite words in constants and variables

Each term for the group operations gives a continuous map into the free
topological group. Its image is contained in a word ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open ArhangelskiiTkachenkoGroups2 FreeTopGroup

variable {X : Type}

/-- Expressions in the generators, with independent variable leaves. -/
inductive Expression (X : Type) where
  | one
  | variableLeaf
  | fixed (x : X)
  | inv (w : Expression X)
  | mul (v w : Expression X)
  deriving Countable

instance : Nonempty (Expression X) := ⟨.one⟩

/-- Variable assignments, addressed by branch choices. -/
abbrev Vars (X : Type) := List Bool → X

/-- Restriction to a subexpression in a product. -/
def part (b : Bool) (p : Vars X) : Vars X := fun s ↦ p (b :: s)

theorem continuous_part [TopologicalSpace X] (b : Bool) :
    Continuous (part b : Vars X → Vars X) := continuous_pi fun s ↦ continuous_apply (b :: s)

/-- Evaluation in the abstract free group. -/
def eval : Expression X → Vars X → FreeTopGroup X
  | .one, _ => 1
  | .fixed x, _ => ι x
  | .variableLeaf, p => ι (p [])
  | .inv w, p => (eval w p)⁻¹
  | .mul v w, p => eval v (part false p) * eval w (part true p)

theorem continuous_eval [TopologicalSpace X] (w : Expression X) : Continuous (eval w) := by
  induction w with
  | one | fixed => exact continuous_const
  | variableLeaf => exact continuous_ι.comp (continuous_apply [])
  | inv w ih => exact ih.inv
  | mul v w ih jh => exact (ih.comp (continuous_part false)).mul (jh.comp (continuous_part true))

private theorem append_letter {n : ℕ} {a : FreeTopGroup X} (ha : a ∈ wordBall ι n) (x : X) :
    a * ι x ∈ wordBall ι (n + 1) ∧ a * (ι x)⁻¹ ∈ wordBall ι (n + 1) :=
  ⟨⟨a,ha,.inr ⟨x,.inl rfl⟩⟩, ⟨a,ha,.inr ⟨x,.inr rfl⟩⟩⟩

private theorem one_letter (x : X) :
    ι x ∈ wordBall ι 1 ∧ (ι x)⁻¹ ∈ wordBall ι 1 := by
  simpa only [one_mul] using append_letter (n := 0) (a := 1) (mem_singleton _) x

private theorem mul_ball {n m : ℕ} {a b : FreeTopGroup X} (ha : a ∈ wordBall ι n)
    (hb : b ∈ wordBall ι m) : a * b ∈ wordBall ι (n + m) := by
  induction m generalizing b with
  | zero =>
    obtain rfl : b = 1 := hb
    rwa [mul_one]
  | succ m ih =>
    obtain ⟨c, hc, rfl | ⟨x, rfl | rfl⟩⟩ := hb
    · exact ⟨_, ih hc, .inl rfl⟩
    · rw [← mul_assoc]
      exact (append_letter (ih hc) x).1
    rw [← mul_assoc]
    exact (append_letter (ih hc) x).2

private theorem inv_ball {n : ℕ} {a : FreeTopGroup X} (ha : a ∈ wordBall ι n) :
    a⁻¹ ∈ wordBall ι n := by
  induction n generalizing a with
  | zero =>
    obtain rfl : a = 1 := ha
    exact inv_one (G := FreeTopGroup X)
  | succ n ih =>
    obtain ⟨c, hc, rfl | ⟨x, rfl | rfl⟩⟩ := ha
    · exact ⟨_, ih hc, .inl rfl⟩
    · rw [mul_inv_rev, add_comm]
      exact mul_ball (one_letter x).2 (ih hc)
    rw [mul_inv_rev, inv_inv, add_comm]
    exact mul_ball (one_letter x).1 (ih hc)

theorem eval_bounded (w : Expression X) : ∃ n, ∀ p, eval w p ∈ wordBall ι n := by
  induction w with
  | one => exact ⟨0, fun _ ↦ mem_singleton _⟩
  | fixed x => exact ⟨1, fun _ ↦ (one_letter x).1⟩
  | variableLeaf => exact ⟨1, fun p ↦ (one_letter (p [])).1⟩
  | inv w ih =>
    obtain ⟨n,hn⟩ := ih
    exact ⟨n, fun p ↦ inv_ball (hn p)⟩
  | mul v w ih jh =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := jh
    exact ⟨n + m, fun p ↦ mul_ball (hn _) (hm _)⟩

theorem eval_fixed (g : FreeTopGroup X) : ∃ w : Expression X, ∀ p, eval w p = g := by
  have hg : g ∈ Subgroup.closure (range ι) := by rw [closure_range_ι]; exact Subgroup.mem_top _
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨a, rfl⟩ := hx
    exact ⟨.fixed a, fun _ ↦ rfl⟩
  | one => exact ⟨.one, fun _ ↦ rfl⟩
  | inv x _ ih =>
    obtain ⟨w, hw⟩ := ih
    exact ⟨.inv w, fun p ↦ congrArg Inv.inv (hw p)⟩
  | mul x y _ _ ih jh =>
    obtain ⟨v, hv⟩ := ih
    obtain ⟨w, hw⟩ := jh
    exact ⟨.mul v w, fun p ↦ congrArg₂ (· * ·) (hv _) (hw _)⟩

end TopologyByExample.OpenProblems.Resolved.FilterWords
