/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IteratedCochain

/-!
# Descent of words in lower squares

Looping a word lowers every index by one. If a lower index was
zero the entire result vanishes. On primitives of a coboundary this
rule lifts to a formula valid for arbitrary cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Iterated

variable {X Y : SSet.{0}} {x : Co X} {p : ℕ} {w : List ℕ}

/-- Evaluation after decrementing the lower indices. -/
def descent : List ℕ → H X →ₗ[F] H X
  | [] => LinearMap.id
  | 0 :: _ => 0
  | (i + 1) :: w => (sq i).comp (descent w)

theorem descent_cons (i : ℕ) (u : List ℕ) (a : H X) :
    descent ((i + 1) :: u) a = sq i (descent u a) := rfl

theorem descent_append (u v : List ℕ) (a : H X) :
    descent (u ++ v) a = descent u (descent v a) := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    cases i with
    | zero => rfl
    | succ i => rw [List.cons_append, descent_cons, ih, descent_cons]

theorem descent_shift (u : List ℕ) (a : H X) : descent (shift u) a = eval u a := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    change sq i (descent (shift u) a) = sq i (eval u a)
    rw [ih]

theorem descent_cases (u : List ℕ) :
    (∃ v, u = shift v) ∨ ∀ {X : SSet.{0}} (a : H X), descent u a = 0 := by
  induction u with
  | nil => exact Or.inl ⟨[], rfl⟩
  | cons i u ih =>
    cases i with
    | zero => exact Or.inr (fun _ ↦ rfl)
    | succ i =>
      rcases ih with ⟨v, rfl⟩ | h
      · exact Or.inl ⟨i :: v, rfl⟩
      · right
        intro X a
        rw [descent_cons, h, map_zero]

theorem valid_of_shift (h : Valid (p + 1) (shift w)) : Valid p w := by
  induction w with
  | nil => trivial
  | cons i w ih =>
    change Valid (p + 1) (shift w) ∧ i + 1 ≤ degree (p + 1) (shift w) at h
    have hv := ih h.1
    exact ⟨hv, Nat.le_of_succ_le_succ (h.2.trans_eq hv.degree_shift)⟩

/-- Cochain formula for the primitive after applying a word to a coboundary. -/
def lower : List ℕ → Co X → Co X
  | [], a => a
  | 0 :: w, a => normCo (cup (lower w a) (d (lower w a)))
  | (i + 1) :: w, a => normCo (transgress i (lower w a))

theorem d_lower (w : List ℕ) (a : Co X) : d (lower w a) = total w (d a) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    cases i with
    | zero =>
      rw [lower, d_normCo, d_cup, d_d, map_zero, add_zero, ih, total,
        transgress_cycle _ (total_cycle _ (d_d _))]
      rfl
    | succ i =>
      rw [lower, d_normCo, d_transgress, ih, total,
        transgress_cycle _ (total_cycle _ (d_d _))]

theorem lower_cycle (w : List ℕ) (hx : d x = 0) : d (lower w x) = 0 := by
  rw [d_lower, hx, total_zero]

theorem cl_lower (w : List ℕ) (hx : d x = 0) : cl (lower w x) = descent w (cl x) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    cases i with
    | zero => rw [lower, lower_cycle _ hx, map_zero, map_zero, map_zero]; rfl
    | succ i =>
      have hd := lower_cycle w hx
      rw [lower, cl_normCo, transgress_cycle _ hd, descent_cons, ← ih, sq_cl _ hd]

theorem lower_pull (w : List ℕ) (f : X ⟶ Y) (a : Co Y) :
    lower w (pull f a) = pull f (lower w a) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    cases i with
    | zero => rw [lower, ih, d_pull, cup_pull, normCo_pull, lower]
    | succ i => rw [lower, ih, transgress_pull, normCo_pull, lower]

end Iterated

end TopologyByExample.CellLike
