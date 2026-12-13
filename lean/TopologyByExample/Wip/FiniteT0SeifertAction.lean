/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SeifertFibre
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An affine action detecting the Seifert fibre

On each of 42 copies of the integer lattice, a generator changes the sheet
and sends (x,y) to (x+u,y+vx+w). Checking the relations on coefficients suffices
for the entire infinite set. The full twist translates vertically by four.
The sheet permutations come from right multiplication on cosets of a cyclic
subgroup of order four in PSL(2,7). Only the tables below enter the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert

namespace Action

/-- Sheet labels. -/
abbrev Sheet := Fin 42
/-- A point in the union of the lattices. -/
abbrev Point := Sheet × ℤ × ℤ
/-- Target sheet and three affine coefficients. -/
abbrev Row := Sheet × ℤ × ℤ × ℤ
/-- An affine map on each sheet. -/
abbrev Table := Sheet → Row

/-- Evaluate a single row. -/
def applyRow (r : Row) (x y : ℤ) : Point :=
  (r.1, x + r.2.1, y + r.2.2.1 * x + r.2.2.2)

/-- Postcompose a row with a table. -/
def step (t : Table) (r : Row) : Row :=
  let s := t r.1
  (s.1, r.2.1 + s.2.1, r.2.2.1 + s.2.2.1, r.2.2.2 + s.2.2.1 * r.2.1 + s.2.2.2)

/-- Invert each affine map after recovering its source sheet. -/
def perm (t : Table) (p : Sheet → Sheet)
    (h : ∀ i, p (t i).1 = i ∧ (t (p i)).1 = i) : Equiv.Perm Point where
  toFun q := applyRow (t q.1) q.2.1 q.2.2
  invFun q :=
    let r := t (p q.1)
    let x := q.2.1 - r.2.1
    (p q.1, x, q.2.2 - r.2.2.2 - r.2.2.1 * x)
  left_inv := by
    rintro ⟨i,x,y⟩
    simp [applyRow, (h i).1]
  right_inv := by
    rintro ⟨i,x,y⟩
    simp [applyRow, (h i).2]

theorem perm_step (t : Table) (p h) (r : Row) (x y : ℤ) :
    perm t p h (applyRow r x y) = applyRow (step t r) x y := by
  simp [perm, applyRow, step, mul_add, add_mul]
  ring_nf
  simp

/-- Affine coefficients for A. -/
def rowsA : Table :=
  ![(6, 0, -2, 4), (0, 2, 2, 4), (1, -2, 0, -4), (2, 0, 2, 2), (3, 0, -2, 0), (4, 0, 0, -2), (5,
    0, 0, 4), (10, 0, 2, 4), (11, 0, 0, 0), (12, 0, 0, 4), (13, 2, 0, 4), (7, 0, 2, 0), (8, -2,
    -2, 0), (9, 0, -2, 0), (16, 0, 2, 4), (17, 0, 0, 4), (18, 0, -2, 0), (19, 0, 0, -2), (20, 0,
    -2, 0), (14, 0, 0, 0), (15, 0, 2, -2), (25, -2, 0, -4), (26, 0, -2, 2), (27, 0, 0, 2), (28,
    0, 2, -4), (29, 0, 2, 4), (30, 0, 2, 0), (31, 0, 0, 4), (32, 0, 0, 2), (22, 2, 0, 0), (33,
    0, -2, 2), (34, 0, -2, 0), (23, 0, 0, 0), (21, 0, 0, 4), (24, 0, 0, 0), (39, 0, -2, 0), (35,
    0, -2, 0), (40, 0, 2, 4), (37, 0, 2, 0), (41, 0, 0, 0), (36, 0, 0, 0), (38, 0, 0, 0)]
/-- Inverse sheet permutation for A. -/
def backA : Sheet → Sheet :=
  ![1, 2, 3, 4, 5, 6, 0, 11, 12, 13, 7, 8, 9, 10, 19, 20, 14, 15, 16, 17, 18, 33, 29, 32, 34,
    21, 22, 23, 24, 25, 26, 27, 28, 30, 31, 36, 40, 38, 41, 35, 37, 39]
/-- The permutation A. -/
def A := perm rowsA backA (by decide +kernel)

/-- Affine coefficients for B. -/
def rowsB : Table :=
  ![(13, 0, 0, 4), (29, 0, 0, 4), (32, 0, 0, 0), (20, 0, 0, 4), (17, 0, 0, 4), (34, 0, 0, 0),
    (33, 0, 0, 0), (40, 0, 0, 4), (25, 0, 0, 0), (21, 0, 0, 4), (36, 0, 0, 0), (7, 0, 0, 0), (2,
    0, 0, 0), (12, 0, 0, 0), (6, 0, 0, 0), (23, 0, 0, 0), (31, 0, 0, 0), (5, 0, 0, 0), (39, 0,
    0, 0), (15, 0, 0, 0), (38, 0, 0, 0), (24, 0, 0, 0), (9, 0, 0, 0), (22, 0, 0, 0), (19, 0, 0,
    0), (1, 0, 0, 0), (3, 0, 0, 0), (4, 0, 0, 0), (0, 0, 0, 0), (10, 0, 0, 0), (28, 0, 0, 0),
    (18, 0, 0, 0), (30, 0, 0, 0), (26, 0, 0, 0), (41, 0, 0, 0), (8, 0, 0, 0), (35, 0, 0, 0),
    (27, 0, 0, 0), (14, 0, 0, 0), (11, 0, 0, 0), (16, 0, 0, 0), (37, 0, 0, 0)]
/-- Inverse sheet permutation for B. -/
def backB : Sheet → Sheet :=
  ![28, 25, 12, 26, 27, 17, 14, 11, 35, 22, 29, 39, 13, 0, 38, 19, 40, 4, 31, 24, 3, 9, 23, 15,
    21, 8, 33, 37, 30, 1, 32, 16, 2, 6, 5, 36, 10, 41, 20, 18, 7, 34]
/-- The permutation B. -/
def B := perm rowsB backB (by decide +kernel)

/-- The identity on a given sheet. -/
def start (i : Sheet) : Row := (i, 0, 0, 0)

theorem aba : A * B * A = B * A * B := by
  have cert : ∀ i, step rowsA (step rowsB (step rowsA (start i))) =
      step rowsB (step rowsA (step rowsB (start i))) := by decide +kernel
  apply Equiv.ext
  rintro ⟨i,x,y⟩
  have init : (i, x, y) = applyRow (start i) x y := by simp [applyRow, start]
  rw [init]
  simp only [Equiv.Perm.mul_apply, A, B, perm_step, cert]

theorem power (i : Sheet) (x y : ℤ) : (A ^ 7 : Equiv.Perm Point) (i,x,y) = (i,x,y+4) := by
  have cert : ∀ i, (step rowsA)^[7] (start i) = (i,0,0,4) := by decide +kernel
  have init : (i, x, y) = applyRow (start i) x y := by simp [applyRow, start]
  rw [init]
  simp only [pow_succ, pow_zero, Equiv.Perm.mul_apply, Equiv.Perm.one_apply, A, perm_step]
  simpa [Function.iterate_succ_apply, applyRow] using
    congrArg (fun r ↦ applyRow r x y) (cert i)

theorem twist : (A * B) ^ 3 = A ^ 7 := by
  have cert : ∀ i, (step rowsA ∘ step rowsB)^[3] (start i) = (i,0,0,4) := by decide +kernel
  apply Equiv.ext
  rintro ⟨i,x,y⟩
  rw [power]
  have init : (i, x, y) = applyRow (start i) x y := by simp [applyRow, start]
  rw [init]
  simp only [pow_succ, pow_zero, Equiv.Perm.mul_apply, Equiv.Perm.one_apply, A, B, perm_step]
  simpa [Function.iterate_succ_apply, applyRow] using
    congrArg (fun r ↦ applyRow r x y) (cert i)

/-- Images of the two braid generators. -/
def generators (i : Fin braid.gens) : Equiv.Perm Point :=
  if i.val = 0 then A else B

theorem relations (r) (hr : r ∈ braid.relSet) : FreeGroup.lift generators r = 1 := by
  have ha : FreeGroup.lift generators (evalWord braid.gens [0]) = A := by
    rw [show [0] = [2 * 0] from rfl, evalWord_cons, letter_two_mul (show 0 < braid.gens by decide),
      evalWord_nil, mul_one, FreeGroup.lift_apply_of]
    rfl
  have hb : FreeGroup.lift generators (evalWord braid.gens [2]) = B := by
    rw [show [2] = [2 * 1] from rfl, evalWord_cons, letter_two_mul (show 1 < braid.gens by decide),
      evalWord_nil, mul_one, FreeGroup.lift_apply_of]
    rfl
  obtain ⟨w, hw, rfl⟩ := hr
  change w ∈ [([0] ++ [2] ++ [0]) ++ invWord ([2] ++ [0] ++ [2]),
    powWord ([0] ++ [2]) 3 ++ invWord (powWord [0] 7)] at hw
  rcases List.mem_cons.mp hw with rfl | hw
  · simp only [evalWord_append, evalWord_invWord, map_mul, map_inv, ha, hb, aba, mul_inv_cancel]
  · obtain rfl := List.mem_singleton.mp hw
    simp only [evalWord_append, evalWord_invWord, evalWord_powWord, map_mul, map_inv, map_pow,
      ha, hb, twist, mul_inv_cancel]

/-- The affine representation of the group. -/
def ρ : braid.Group →* Equiv.Perm Point :=
  PresentedGroup.toGroup (f := generators) relations

theorem image_a : ρ a = A := by
  unfold a ρ
  rw [braid.elem_gen (show 0 < braid.gens by decide), PresentedGroup.toGroup.of]
  rfl

theorem image_pow (n : ℕ) (i : Sheet) (x y : ℤ) :
    ρ (fibre ^ n) (i,x,y) = (i,x,y + 4 * n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', map_mul, Equiv.Perm.mul_apply, ih, fibre_eq, map_pow, image_a, power]
    push_cast
    ring_nf

theorem image_b : ρ b = B := by
  unfold b ρ
  rw [braid.elem_gen (show 1 < braid.gens by decide), PresentedGroup.toGroup.of]
  rfl

/-- A word preserving sheet zero and translating its horizontal coordinate by two. -/
def drift := a * b * b * b * a * a * a * b * b * b * a * a

theorem image_drift (x y : ℤ) : ρ drift (0,x,y) = (0,x+2,y+16) := by
  have init : ((0 : Sheet), x, y) = applyRow (start 0) x y := by simp [applyRow, start]
  have cert : step rowsA (step rowsB (step rowsB (step rowsB
      (step rowsA (step rowsA (step rowsA (step rowsB (step rowsB
      (step rowsB (step rowsA (step rowsA (start 0)))))))))))) = (0,2,0,16) := by decide +kernel
  rw [init]
  simp only [drift, map_mul, image_a, image_b, Equiv.Perm.mul_apply, A, B, perm_step, cert]
  simp [applyRow]

theorem drift_pow (n : ℕ) : ρ (drift ^ n) (0,0,0) = (0, 2 * (n : ℤ), 16 * (n : ℤ)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', map_mul, Equiv.Perm.mul_apply, ih, image_drift]
    push_cast
    ring_nf

end Action

theorem fibre_infinite : ¬IsOfFinOrder fibre := by
  apply not_isOfFinOrder_of_injective_pow
  intro m n h
  have e := congrArg (fun g ↦ Action.ρ g (0,0,0)) h
  simp only [Action.image_pow, Prod.mk.injEq] at e
  omega

assert_standard_axioms fibre_infinite

end TopologyByExample.FinitePoset.SmallOrders.Seifert
