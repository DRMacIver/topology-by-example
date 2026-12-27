/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Locality
public import TopologyByExample.Theorems.CellLike.Ring

/-!
# Steenrod squares on simplicial cohomology

We use lower indexing for the operation on the completed ring. On a
class of degree p the i-th lower square is the ordinary square of
superscript p−i. The resulting linear maps are natural.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {i j p : ℕ} {a b : Co X}

theorem cl_cupI_symm (i : ℕ) (ha : d a = 0) (hb : d b = 0) :
    cl (cupI i a b) + cl (cupI i b a) = 0 := by
  rw [← map_add]
  exact cl_zero_of_exact ⟨cupI (i + 1) a b, (d_cupI_cycles i ha hb).symm⟩

theorem cl_square_add (i : ℕ) (ha : d a = 0) (hb : d b = 0) :
    cl (cupI i (a + b) (a + b)) = cl (cupI i a a) + cl (cupI i b b) := by
  simp only [map_add, LinearMap.add_apply]
  have h := eq_of_sum_zero (cl_cupI_symm i ha hb)
  rw [h]
  calc
    _ = cl (cupI i a a) + (cl (cupI i b a) + cl (cupI i b a)) + cl (cupI i b b) := by ac_rfl
    _ = _ := by rw [twice_zero, add_zero]

theorem cl_square_d (i : ℕ) (a : Co X) : cl (cupI i (d a) (d a)) = 0 := by
  cases i with
  | zero => exact cl_cup_d a (d_d a)
  | succ i => exact cl_zero_of_exact ⟨transgress i a, (d_transgress i a).symm⟩

/-- Lower-index Steenrod square, with index zero giving the ring square. -/
def sq (i : ℕ) : H X →ₗ[F] H X where
  toFun x := cl (cupI i x.val x.val)
  map_add' x y := cl_square_add i x.d_val y.d_val
  map_smul' r x := by rcases F_cases r with h | h <;> simp [h]

theorem sq_def (i : ℕ) (x : H X) : sq i x = cl (cupI i x.val x.val) := rfl

theorem sq_cl (i : ℕ) (ha : d a = 0) : sq i (cl a) = cl (cupI i a a) := by
  obtain ⟨c, hc⟩ := cl_exact ha
  rw [sq_def, hc, cl_square_add i ha (d_d _), cl_square_d, add_zero]

theorem sq_act (i : ℕ) (f : X ⟶ Y) (x : H Y) : sq i (act f x) = act f (sq i x) := by
  rw [act_def, sq_cl i (by rw [d_pull, x.d_val, map_zero]), cupI_pull,
    sq_def i x, act_cl f (cycle_cupI_square i x.d_val)]

theorem sq_zero (x : H X) : sq 0 x = x * x := rfl

theorem sq_degree {x : H X} (hx : Pure p x.val) (i : ℕ) :
    Pure (p + p - i) (sq i x).val := (hx.on_cupI hx i).on_cl

theorem sq_unstable {x : H X} (hx : Pure p x.val) (hi : p < i) : sq i x = 0 := by
  rw [sq_def, cupI_unstable hx x.normal hi, map_zero]

theorem sq_bottom {x : H X} (hx : Pure p x.val) : sq p x = x := by
  rw [sq_def, cupI_bottom hx x.normal, x.cl_val_eq]

/-- Steenrod operation of superscript j, acting on classes of degree p. -/
def Sq (p j : ℕ) : H X →ₗ[F] H X := if j ≤ p then sq (p - j) else 0

theorem Sq_degree {x : H X} (hx : Pure p x.val) (j : ℕ) :
    Pure (p + j) (Sq p j x).val := by
  unfold Sq
  split
  · convert sq_degree hx (p - j) using 1
    omega
  · intro t _
    rfl

theorem Sq_zero {x : H X} (hx : Pure p x.val) : Sq p 0 x = x := by
  rw [Sq, ite_eq_left (Nat.zero_le _), Nat.sub_zero, sq_bottom hx]

theorem Sq_top (p : ℕ) (x : H X) : Sq p p x = x * x := by
  rw [Sq, ite_eq_left le_rfl, Nat.sub_self, sq_zero]

theorem Sq_unstable (x : H X) (h : p < j) : Sq p j x = 0 := by
  rw [Sq, ite_eq_right (not_le.mpr h), LinearMap.zero_apply]

theorem Sq_act (p j : ℕ) (f : X ⟶ Y) (x : H Y) : Sq p j (act f x) = act f (Sq p j x) := by
  unfold Sq
  split
  · exact sq_act _ _ _
  · simp

end TopologyByExample.CellLike
