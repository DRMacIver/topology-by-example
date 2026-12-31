/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Subgroup
import Mathlib.Tactic.Group

/-!
# A transversal adapted to the long cycles

Choose representatives for the cosets of the marked stabilizer so
that each step along a long cycle is given by the third rotation
in reverse. The first return to the marked sheet is then trivial
on every such step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function Fin.CommRing

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- The reverse of the last rotation. -/
def step : first.D := first.rot 0 * first.rot 1

theorem step_sheet : sheets step = left * right := by rw [step, map_mul, sheets_left, sheets_right]

theorem step_order : step ^ 55 = 1 := by
  have h : first.rot 2 ^ 55 = 1 := first.rot_pow 2
  rwa [rot_two, inv_pow, inv_eq_one] at h

/-- Chosen representative at the beginning of each long cycle. -/
def start (i : Fin 4) : first.D :=
  if i = 0 then path⁻¹ else (transitive (visit i 0)).choose

theorem start_sheet (i : Fin 4) : sheets (start i) 1 = visit i 0 := by
  unfold start
  split
  · subst i
    rw [map_inv, show visit 0 0 = 0 by decide +kernel]
    exact (sheets path).symm_apply_eq.mpr path_mark.symm
  exact (transitive _).choose_spec

theorem exists_rep : ∃ r : Sheet → first.D, r 1 = 1 ∧
    ∀ i j, r (visit i j) = step ^ j.val * start i := by
  classical
  let r (s : Sheet) := if h : ∃ p : Fin 4 × Fin 55, s = visit p.1 p.2 then
    step ^ h.choose.2.val * start h.choose.1 else 1
  refine ⟨r, dite_eq_right ?_, ?_⟩
  · rintro ⟨p, hp⟩
    exact visit_ne _ _ hp.symm
  intro i j
  have h : ∃ p : Fin 4 × Fin 55, visit i j = visit p.1 p.2 := ⟨(i, j), rfl⟩
  rw [show r (visit i j) = _ from dite_eq_left h, ← (visit_inj h.choose_spec).1,
    ← (visit_inj h.choose_spec).2]

/-- The chosen word taking the marked sheet to a given sheet. -/
def rep : Sheet → first.D := exists_rep.choose

theorem rep_base : rep 1 = 1 := exists_rep.choose_spec.1

theorem rep_visit (i : Fin 4) (j : Fin 55) : rep (visit i j) = step ^ j.val * start i :=
  exists_rep.choose_spec.2 _ _

theorem rep_zero : rep 0 = path⁻¹ := by
  have he := rep_visit 0 0
  rw [show visit 0 0 = 0 by decide +kernel] at he
  simpa [start] using he

theorem rep_sheet (s : Sheet) : sheets (rep s) 1 = s := by
  rcases visit_cases s with rfl | ⟨i, j, rfl⟩
  · rw [rep_base, map_one sheets]
    rfl
  rw [rep_visit, map_mul, map_pow, step_sheet, Perm.mul_apply, start_sheet, advance_pow,
    zero_add, show (j.val : Fin 55) = j from Fin.ext (Nat.mod_eq_of_lt j.isLt)]

theorem rep_advance (s : Sheet) (hs : s ≠ 1) : rep (sheets step s) = step * rep s := by
  obtain ⟨i, j, rfl⟩ := (visit_cases s).resolve_left hs
  rw [step_sheet, advance, rep_visit, rep_visit, ← mul_assoc, ← pow_succ']
  have hv : (j + 1).val = (j.val + 1) % 55 := rfl
  have ho : orderOf step = 55 := by
    have := Letters.first_realizes.exact_order 2
    rw [rot_two, orderOf_inv] at this
    exact this
  have hp (k : ℕ) : step ^ (k % 55) = step ^ k := by rw [← ho, pow_mod_orderOf]
  rw [hv, hp]

end TopologyByExample.TriangleGroups.Marked
