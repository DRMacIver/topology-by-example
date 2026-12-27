/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Square

/-!
# Iterating lower Steenrod squares

The outermost operation comes first in a word. Shifting all indices
up by one shifts the output degree by one on an input shifted by one.
Prepending zero indices iterates the ordinary square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

namespace Iterated

variable {X Y : SSet.{0}} {n i r : ℕ} {u v : List ℕ}

/-- Output degree. -/
def degree (n : ℕ) : List ℕ → ℕ
  | [] => n
  | i :: u => degree n u + degree n u - i

/-- Each lower index is at most the degree to which it applies. -/
def Valid (n : ℕ) : List ℕ → Prop
  | [] => True
  | i :: u => Valid n u ∧ i ≤ degree n u

/-- The additive operation represented by a word. -/
def eval : List ℕ → H X →ₗ[F] H X
  | [] => LinearMap.id
  | i :: u => (sq i).comp (eval u)

theorem eval_nil (x : H X) : eval [] x = x := rfl

theorem eval_cons (i : ℕ) (u : List ℕ) (x : H X) : eval (i :: u) x = sq i (eval u x) := rfl

theorem eval_append (u v : List ℕ) (x : H X) : eval (u ++ v) x = eval u (eval v x) := by
  induction u with
  | nil => rfl
  | cons i u ih => rw [List.cons_append, eval_cons, ih, eval_cons]

theorem eval_act (u : List ℕ) (f : X ⟶ Y) (x : H Y) :
    eval u (act f x) = act f (eval u x) := by
  induction u with
  | nil => rfl
  | cons i u ih => rw [eval_cons, ih, sq_act, eval_cons]

theorem pure (u : List ℕ) {x : H X} (h : Pure n x.val) :
    Pure (degree n u) (eval u x).val := by
  induction u with
  | nil => exact h
  | cons i u ih => exact sq_degree ih i

theorem Valid.lower (h : Valid n u) : n ≤ degree n u := by
  induction u with
  | nil => exact le_rfl
  | cons i u ih =>
    rw [Valid] at h
    rw [degree]
    have := ih h.1
    omega

theorem Valid.append (hv : Valid n v) (hu : Valid (degree n v) u) :
    Valid n (u ++ v) := by
  have hd (w : List ℕ) : degree n (w ++ v) = degree (degree n v) w := by
    induction w with
    | nil => rfl
    | cons i w ih => simp only [List.cons_append, degree, ih]
  induction u with
  | nil => exact hv
  | cons i u ih =>
    rw [List.cons_append, Valid, hd]
    exact ⟨ih hu.1, hu.2⟩

/-- Increase all lower indices by one. -/
def shift (u : List ℕ) := u.map Nat.succ

theorem Valid.degree_shift (h : Valid n u) :
    degree (n + 1) (shift u) = degree n u + 1 := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    rw [Valid] at h
    change degree (n + 1) (shift u) + degree (n + 1) (shift u) - (i + 1) =
      degree n u + degree n u - i + 1
    rw [ih h.1]
    omega

theorem Valid.shifted (h : Valid n u) : Valid (n + 1) (shift u) := by
  induction u with
  | nil => trivial
  | cons i u ih =>
    change Valid (n + 1) (shift u) ∧ i + 1 ≤ degree (n + 1) (shift u)
    rw [Valid] at h
    rw [h.1.degree_shift]
    exact ⟨ih h.1, Nat.succ_le_succ h.2⟩

/-- Apply the top square r times after a word. -/
def dyadic (r : ℕ) (u : List ℕ) := List.replicate r 0 ++ u

theorem dyadic_step (r : ℕ) (u : List ℕ) : dyadic (r + 1) u = 0 :: dyadic r u := by
  rw [dyadic, List.replicate_succ, List.cons_append]
  rfl

theorem degree_dyadic (r : ℕ) (u : List ℕ) (n : ℕ) :
    degree n (dyadic r u) = 2 ^ r * degree n u := by
  induction r with
  | zero => rw [pow_zero, one_mul]; rfl
  | succ r ih =>
    rw [dyadic_step, degree, Nat.sub_zero, ih, pow_succ', mul_assoc, two_mul]

theorem eval_dyadic (r : ℕ) (u : List ℕ) (x : H X) :
    eval (dyadic r u) x = eval u x ^ (2 ^ r) := by
  induction r with
  | zero => rw [pow_zero, pow_one]; rfl
  | succ r ih =>
    rw [dyadic_step, eval_cons, sq_zero, ih, pow_succ, pow_mul, pow_two]

theorem Valid.dyadic_word (h : Valid n u) (r : ℕ) : Valid n (dyadic r u) := by
  induction r with
  | zero => exact h
  | succ r ih =>
    rw [dyadic_step, Valid]
    exact ⟨ih, Nat.zero_le _⟩

end Iterated

end TopologyByExample.CellLike
