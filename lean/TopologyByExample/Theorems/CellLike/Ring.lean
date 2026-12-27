/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Classes
public import TopologyByExample.Theorems.CellLike.CupI
public import TopologyByExample.Theorems.CellLike.Triple
public import Mathlib.Algebra.Algebra.Defs

/-!
# The completed mod two cohomology ring

The multiplication induced by the cup product is commutative and
associative. Every simplicial map induces a homomorphism of algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {a b : Co X}

theorem cycle_cup (ha : d a = 0) (hb : d b = 0) : d (cup a b) = 0 := by
  rw [d_cup, ha, hb, map_zero, LinearMap.zero_apply, map_zero, add_zero]

theorem cl_cup_comm (ha : d a = 0) (hb : d b = 0) : cl (cup a b) = cl (cup b a) := by
  apply eq_of_sum_zero
  rw [← map_add]
  exact cl_zero_of_exact ⟨cupI 1 a b, (d_cupI_cycles 0 ha hb).symm⟩

theorem cl_cup_d (a : Co X) (hb : d b = 0) : cl (cup (d a) b) = 0 :=
  cl_zero_of_exact ⟨cup a b, by rw [d_cup, hb, map_zero, add_zero]⟩

theorem cl_cup_rep (ha : d a = 0) (hb : d b = 0) :
    cl (cup (cl a).val b) = cl (cup a b) := by
  obtain ⟨c, hc⟩ := cl_exact ha
  rw [hc, map_add, LinearMap.add_apply, map_add, cl_cup_d _ hb, add_zero]

namespace H

instance : Mul (H X) := ⟨fun x y ↦ cl (cup x.val y.val)⟩

instance : One (H X) := ⟨cl (unitCo X)⟩

theorem mul_def (x y : H X) : x * y = cl (cup x.val y.val) := rfl

theorem one_def : (1 : H X) = cl (unitCo X) := rfl

theorem comm (x y : H X) : x * y = y * x := cl_cup_comm x.d_val y.d_val

theorem one_l (x : H X) : 1 * x = x := by
  rw [one_def, mul_def, cl_cup_rep (d_unitCo _) x.d_val, unitCo_cup, x.cl_val_eq]

theorem cl_mul (ha : d a = 0) (hb : d b = 0) :
    cl a * cl b = cl (cup a b) := by
  rw [mul_def, cl_cup_rep ha (d_val _), cl_cup_comm ha (d_val _), cl_cup_rep hb ha,
    cl_cup_comm hb ha]

theorem assoc (x y z : H X) : x * y * z = x * (y * z) := by
  rw [mul_def x y, mul_def y z, mul_def, cl_cup_rep (cycle_cup x.d_val y.d_val) z.d_val,
    comm x, mul_def, cl_cup_rep (cycle_cup y.d_val z.d_val) x.d_val,
    cl_cup_comm (cycle_cup y.d_val z.d_val) x.d_val]
  exact cl_cup_assoc x.d_val y.d_val z.d_val

instance : CommRing (H X) where
  mul_assoc := assoc
  mul_comm := comm
  one_mul := one_l
  mul_one x := (comm x _).trans (one_l _)
  left_distrib x y z := by simp [mul_def]
  right_distrib x y z := by simp [mul_def]
  zero_mul x := by simp [mul_def]
  mul_zero x := by simp [mul_def]

instance : Algebra F (H X) :=
  Algebra.ofModule (by intro r x y; simp [mul_def]) (by intro r x y; simp [mul_def])

end H

theorem act_one (f : X ⟶ Y) : act f 1 = 1 := by
  rw [H.one_def, act_cl f (d_unitCo _), pull_unitCo]
  rfl

theorem act_mul (f : X ⟶ Y) (x y : H Y) : act f (x * y) = act f x * act f y := by
  rw [H.mul_def, act_cl f (cycle_cup x.d_val y.d_val), ← cup_pull, act_def, act_def,
    H.cl_mul (by rw [d_pull, x.d_val, map_zero]) (by rw [d_pull, y.d_val, map_zero])]

/-- Cohomological pullback as an algebra homomorphism. -/
def actAlg (f : X ⟶ Y) : H Y →ₐ[F] H X :=
  AlgHom.ofLinearMap (act f) (act_one f) (act_mul f)

theorem actAlg_apply (f : X ⟶ Y) (x : H Y) : actAlg f x = act f x := rfl

end TopologyByExample.CellLike
