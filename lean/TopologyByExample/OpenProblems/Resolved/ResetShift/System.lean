/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ResetShift.Controls

/-!
# The two-sided shift with isolated controls

At site i we record a control in the unit interval and a state in X. Together these
determine the state at site i + 1. At least one of every two consecutive controls is
zero. Thus a shift-fixed configuration would give a fixed point of the transition
at control zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ResetShift

open Set
open scoped unitInterval

variable {X : Type} (T : I × X → X)

/-- Configurations satisfying the transition rule and the separation constraint. -/
def system : Set (ℤ → I × X) := {x |
  Separated (fun i ↦ (x i).1) ∧ ∀ i, (x (i + 1)).2 = T (x i)}

theorem closed_system [TopologicalSpace X] [T2Space X] (hT : Continuous T) :
    IsClosed (system T) := by
  have he : system T = ⋂ i : ℤ,
      ({x : ℤ → I × X | (x i).1 = 0} ∪ {x | (x (i + 1)).1 = 0}) ∩
        {x | (x (i + 1)).2 = T (x i)} := by
    ext x
    simp only [system, Separated, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, forall_and]
  rw [he]
  exact isClosed_iInter fun i ↦
    ((isClosed_eq (continuous_apply i).fst continuous_const).union
      (isClosed_eq (continuous_apply (i + 1)).fst continuous_const)).inter
        (isClosed_eq (continuous_apply (i + 1)).snd (hT.comp (continuous_apply i)))

/-- Translate the indices by an integer. -/
def move (k : ℤ) (x : system T) : system T :=
  ⟨fun i ↦ x.val (k + i), fun i ↦ by
    dsimp only
    rw [← add_assoc]
    exact x.property.1 (k + i), fun i ↦ by
    dsimp only
    rw [← add_assoc]
    exact x.property.2 (k + i)⟩

theorem continuous_move [TopologicalSpace X] (k : ℤ) : Continuous (move T k) :=
  (continuous_pi fun i ↦ (continuous_apply (k + i)).comp
    (continuous_subtypeVal (p := fun x ↦ x ∈ system T))).subtype_mk _

/-- The shift is always invertible, even for noninvertible transitions. -/
def shift [TopologicalSpace X] : system T ≃ₜ system T where
  toFun := move T 1
  invFun := move T (-1)
  left_inv x := Subtype.ext (funext fun i ↦ by simp [move])
  right_inv x := Subtype.ext (funext fun i ↦ by simp [move])
  continuous_toFun := continuous_move T _
  continuous_invFun := continuous_move T _

theorem shift_ne [TopologicalSpace X] (hf : ∀ x, T (0, x) ≠ x) (x : system T) :
    shift T x ≠ x := by
  intro h
  have he : x.val 1 = x.val 0 := by
    simpa [shift, move] using congrArg (fun y ↦ y.val 0) h
  have hs := x.property.1 0
  have ht := x.property.2 0
  simp only [zero_add, he, or_self] at hs
  rw [zero_add, he, show x.val 0 = ((x.val 0).1, (x.val 0).2) from rfl, hs] at ht
  exact hf _ ht.symm

/-- The alternating controls have a canonical orbit when control one always sends the
state to p. -/
def last (p : X) (hp : ∀ x, T (1, x) = p) : system T :=
  ⟨fun i ↦ (target i, if i % 2 = 0 then T (0, p) else p), separated_target, fun i ↦ by
    dsimp only [target]
    split_ifs <;> first | rfl | exact (hp _).symm | omega⟩

theorem last_unique {p : X} (hp : ∀ x, T (1, x) = p) (x : system T)
    (hs : ∀ i, (x.val i).1 = target i) : x = last T p hp := by
  have ho (i : ℤ) (hi : i % 2 ≠ 0) : (x.val i).2 = p := by
    have ht := x.property.2 (i - 1)
    rw [sub_add_cancel, show x.val (i - 1) = ((x.val (i - 1)).1,
        (x.val (i - 1)).2) from rfl, hs, target,
      ite_eq_left (show (i - 1) % 2 = 0 by omega), hp] at ht
    exact ht
  apply Subtype.ext
  funext i
  refine Prod.ext (hs i) ?_
  by_cases hi : i % 2 = 0
  · have ht := x.property.2 (i - 1)
    have hn : (i - 1) % 2 ≠ 0 := by omega
    rw [sub_add_cancel, show x.val (i - 1) = ((x.val (i - 1)).1,
        (x.val (i - 1)).2) from rfl, hs, target, ite_eq_right hn, ho _ hn] at ht
    simpa only [last, ite_eq_left hi] using ht
  · simpa only [last, ite_eq_right hi] using ho i hi

end TopologyByExample.OpenProblems.Resolved.ResetShift
