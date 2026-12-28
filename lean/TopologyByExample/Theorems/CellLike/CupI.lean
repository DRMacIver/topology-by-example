/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.BinaryDegree

/-!
# Higher cup products over the field with two elements

The cup-i formulas apply to arbitrary cochains. In particular the
transgression formula supplies an explicit primitive for a higher square
of a coboundary and is natural in the underlying simplicial set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {i n p q : ℕ} {a b : Co X}

/-- Steenrod's higher cup products, starting with the ordinary cup product. -/
def cupI (i : ℕ) : Co X →ₗ[F] Co X →ₗ[F] Co X := (aw.diagonal i).ev

@[simp] theorem cupI_zero (a b : Co X) : cupI 0 a b = cup a b := rfl

theorem cupI_pull (f : X ⟶ Y) (a b : Co Y) (i : ℕ) :
    cupI i (pull f a) (pull f b) = pull f (cupI i a b) :=
  (aw.diagonal i).ev_pull _ _ _

theorem cupI_degree (i : ℕ) (ha : Pure p a) (hb : Pure q b) (x : X.S)
    (h : x.dim + i ≠ p + q) : cupI i a b x = 0 :=
  Op.degree_diagonal degree_aw i ha hb x h

theorem Pure.cupI_of_eq (ha : Pure p a) (hb : Pure q b) (e : n + i = p + q) :
    Pure n (cupI i a b) :=
  fun x hx ↦ cupI_degree i ha hb x (by omega)

theorem Pure.on_cupI (ha : Pure p a) (hb : Pure q b) (i : ℕ) :
    Pure (p + q - i) (cupI i a b) :=
  fun x hx ↦ cupI_degree i ha hb x (by omega)

theorem cupI_zero_of_lt (ha : Pure p a) (hb : Pure q b) (h : p + q < i) :
    cupI i a b = 0 := by
  funext x
  exact cupI_degree i ha hb x (by omega)

/-- The higher diagonal identity. -/
theorem d_cupI_succ (i : ℕ) (a b : Co X) :
    d (cupI (i + 1) a b) = cupI i a b + cupI i b a +
      (cupI (i + 1) (d a) b + cupI (i + 1) a (d b)) := by
  apply sum_cancel_iff.mp
  unfold cupI
  rw [← Op.ev_boundary]
  exact (aw.diagonal_coherent closed_aw).step i a b

theorem d_cupI_square (i : ℕ) (a : Co X) :
    d (cupI i a a) = cupI i (d a) a + cupI i a (d a) := by
  cases i with
  | zero => exact d_cup a a
  | succ i => rw [d_cupI_succ, twice_zero, zero_add]

theorem cycle_cupI_square (i : ℕ) (ha : d a = 0) : d (cupI i a a) = 0 := by
  rw [d_cupI_square, ha, map_zero, map_zero, LinearMap.zero_apply, add_zero]

theorem d_cupI_cycles (i : ℕ) (ha : d a = 0) (hb : d b = 0) :
    d (cupI (i + 1) a b) = cupI i a b + cupI i b a := by
  rw [d_cupI_succ, ha, hb, map_zero, map_zero, LinearMap.zero_apply, add_zero, add_zero]

/-- Cochain formula for transgressing a higher square. -/
def transgress (i : ℕ) (a : Co X) : Co X := cupI i a a + cupI (i + 1) a (d a)

theorem transgress_pull (i : ℕ) (f : X ⟶ Y) (a : Co Y) :
    transgress i (pull f a) = pull f (transgress i a) := by
  rw [transgress, d_pull, cupI_pull, cupI_pull, ← map_add]
  rfl

theorem d_transgress (i : ℕ) (a : Co X) :
    d (transgress i a) = cupI (i + 1) (d a) (d a) := by
  rw [transgress, map_add, d_cupI_square, d_cupI_succ, d_d, map_zero, add_zero,
    add_comm (cupI i (d a) a), cancel_left]

theorem transgress_cycle (i : ℕ) (ha : d a = 0) : transgress i a = cupI i a a := by
  rw [transgress, ha, map_zero, add_zero]

theorem Pure.transgress (ha : Pure p a) (i : ℕ) :
    Pure (p + p - i) (transgress i a) := by
  refine (ha.on_cupI ha i).add ?_
  convert ha.on_cupI ha.d (i + 1) using 1
  omega

end TopologyByExample.CellLike
