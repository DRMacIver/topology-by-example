/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PrimitiveOps

/-!
# Top square on operation spaces

At positive input degree the top square shifts the dyadic index
of each simple generator. In particular top square is injective on
every space of operations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {p q : ℕ}

namespace Space.Frame

variable (A : Frame p)

/-- The dyadic shift. -/
def increase : ℕ × A.Index ↪ ℕ × A.Index where
  toFun i := (i.1 + 1, i.2)
  inj' := by
    rintro ⟨r, i⟩ ⟨s, j⟩ h
    simpa using h

theorem increase_word (i : ℕ × A.Index) :
    A.simpleWord (A.increase i) = 0 :: A.simpleWord i :=
  Iterated.dyadic_step _ _

theorem increase_deg (i : ℕ × A.Index) :
    A.simple.deg (A.increase i) = A.simple.deg i + A.simple.deg i := by
  rw [evaluate_degree, A.increase_word, Iterated.degree, Nat.sub_zero, evaluate_degree]

theorem increase_val (i : ℕ × A.Index) :
    A.simple.val (A.increase i) = sq 0 (A.simple.val i) := by
  rw [evaluate_value, A.increase_word, Iterated.eval_cons, evaluate_value]

theorem increase_total (s : Finset (ℕ × A.Index)) :
    A.simple.total (s.map A.increase) = sq 0 (A.simple.total s) := by
  simp only [Family.total, sum_map, A.increase_val, map_sum]

theorem increase_at {s : Finset (ℕ × A.Index)} (hs : A.simple.At q s) :
    A.simple.At (q + q) (s.map A.increase) := by
  intro j hj
  obtain ⟨i, hi, rfl⟩ := mem_map.mp hj
  rw [A.increase_deg, hs i hi]

include A in
theorem square_eq_zero {a : SqOp p q} (h : sq 0 a.val = 0) : a = 0 := by
  obtain ⟨s, hs, he⟩ := A.expand a
  have hempty := A.simple_independent _ (A.increase_at hs)
    ((A.increase_total s).trans (by rw [he, h]))
  have e : s = ∅ := by simpa using hempty
  apply Subtype.ext
  rw [← he, e, Family.total_empty, Submodule.coe_zero]

end Space.Frame

namespace SqOp

theorem top_comp_eq_zero {a : SqOp p q} (h : (top q).comp a = 0) : a = 0 := by
  have e : sq 0 a.val = 0 := by
    rw [sq_zero, ← top_val, h, Submodule.coe_zero]
  cases p with
  | zero =>
    cases q with
    | zero =>
      rw [sq_bottom a.pure] at e
      exact Subtype.ext e
    | succ q => exact a.zero_left (Nat.succ_pos _)
  | succ p => exact (Space.frame p).square_eq_zero e

theorem top_injective (p q : ℕ) : Injective (fun a : SqOp p q ↦ (top q).comp a) := by
  intro a b h
  apply eq_of_sum_zero
  apply top_comp_eq_zero
  rw [comp_add, show (top q).comp a = _ from h, twice_zero]

end SqOp

end TopologyByExample.CellLike
