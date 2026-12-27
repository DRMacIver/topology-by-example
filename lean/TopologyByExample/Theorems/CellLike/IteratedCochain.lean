/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Iterated
public import TopologyByExample.Theorems.CellLike.Transgressive

/-!
# Cochain representatives of iterated squares

Normalize after each transgression. Taking the differential commutes
with these cochain operations if every lower index is increased by one.
On cycles their classes are the usual iterated squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Iterated

variable {B E X Y : SSet.{0}} {f : E ⟶ B} {C : Charts f X} {b : Co E} {c : Co X}
  {n : ℕ} {u : List ℕ}

/-- The normalized transgression formula applied along a word. -/
def total : List ℕ → Co X → Co X
  | [], a => a
  | i :: w, a => normCo (transgress i (total w a))

theorem total_append (u v : List ℕ) (a : Co X) :
    total (u ++ v) a = total u (total v a) := by
  induction u with
  | nil => rfl
  | cons i u ih => simp only [List.cons_append, total, ih]

theorem total_normal (u : List ℕ) (h : Normal n c) :
    Normal (degree n u) (total u c) := by
  induction u with
  | nil => exact h
  | cons i u ih => exact ⟨(ih.pure.transgress i).on_normCo, nrm_normCo _⟩

theorem total_pull (u : List ℕ) (f : X ⟶ Y) (a : Co Y) :
    total u (pull f a) = pull f (total u a) := by
  induction u with
  | nil => rfl
  | cons i u ih => rw [total, ih, transgress_pull, normCo_pull, total]

theorem total_zero (u : List ℕ) (X : SSet.{0}) : total u (0 : Co X) = 0 := by
  induction u with
  | nil => rfl
  | cons i u ih => rw [total, ih, transgress_cycle _ (map_zero _), map_zero, map_zero]

theorem total_cycle (u : List ℕ) (hc : d c = 0) : d (total u c) = 0 := by
  induction u with
  | nil => exact hc
  | cons i u ih =>
    rw [total, d_normCo, transgress_cycle _ ih, cycle_cupI_square _ ih, map_zero]

theorem cl_total (u : List ℕ) (hc : d c = 0) : cl (total u c) = eval u (cl c) := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    have hd := total_cycle u hc
    rw [total, cl_normCo, transgress_cycle _ hd, eval_cons, ← ih, sq_cl _ hd]

theorem d_total (u : List ℕ) (a : Co X) : d (total u a) = total (shift u) (d a) := by
  induction u with
  | nil => rfl
  | cons i u ih =>
    change d (normCo (transgress i (total u a))) =
      normCo (transgress (i + 1) (total (shift u) (d a)))
    rw [d_normCo, d_transgress, ih, transgress_cycle _ (total_cycle _ (d_d _))]

theorem total_trace (u : List ℕ) (h : Trace C b c) : Trace C (total u b) (total u c) := by
  intro p x i
  rw [← total_pull, h]

theorem total_boundary (u : List ℕ) {a : Co B} (h : d b = pull f a) :
    d (total u b) = pull f (total (shift u) a) := by rw [d_total, h, total_pull]

end Iterated

namespace Transgressive

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X} {I J : Type*}
  (T : Transgressive C I)

/-- Apply a word separately to each of a family of transgressive classes,
allowing repetitions and arbitrary new indices. -/
def words (e : J → I) (w : J → List ℕ) (h : ∀ j, Iterated.Valid (T.deg (e j)) (w j)) :
    Transgressive C J where
  deg j := Iterated.degree (T.deg (e j)) (w j)
  positive j := (T.positive _).trans_le (h j).lower
  a j := Iterated.total (Iterated.shift (w j)) (T.a (e j))
  b j := Iterated.total (w j) (T.b (e j))
  v j := Iterated.total (w j) (T.v (e j))
  norm_a j := by rw [← (h j).degree_shift]; exact Iterated.total_normal _ (T.norm_a _)
  norm_b j := Iterated.total_normal _ (T.norm_b _)
  pure_v j := by
    induction w j with
    | nil => exact T.pure_v _
    | cons i u ih => exact (ih.transgress i).on_normCo
  cycle_a j := Iterated.total_cycle _ (T.cycle_a _)
  cycle_v j := Iterated.total_cycle _ (T.cycle_v _)
  trace j := Iterated.total_trace _ (T.trace _)
  differential j := Iterated.total_boundary _ (T.differential _)

end Transgressive

end TopologyByExample.CellLike
