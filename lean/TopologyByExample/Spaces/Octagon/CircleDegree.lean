/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CircleTopology
public import TopologyByExample.Spaces.Octagon.PathClass

/-!
# Winding numbers in first homology

The difference of two paths making consecutive whole turns represents
the oriented circle class. Indeed, subtracting a common angular velocity
moves the paths to the two semicircles. The three-path identity then
computes all integral winding numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel

/-- The oriented circle generator in angular coordinates. -/
def epsilon : H Turn 1 := hmap angle.toContinuousMap 1 generator

theorem epsilon_generator : Generator epsilon :=
  circle_generator.image (hmap_equiv angle.toHomotopyEquiv 1)

theorem gamma_epsilon (i : Fin 3) : hmap (gamma i) 1 epsilon = alpha i := by
  have he : (gamma i).comp angle.toContinuousMap = cuff i :=
    ContinuousMap.ext (gamma_angle i)
  rw [epsilon, ← hmap_comp, he]
  rfl

theorem circle_vanish (n : ℕ) : Subsingleton (H Turn (n + 2)) := by
  have := Parallel.vanish Bool n
  exact (hmap_equiv angle.toHomotopyEquiv (n + 2)).2.subsingleton

/-- Angular motion at a prescribed integral speed. -/
def turnPath (n : ℤ) : Path (0 : Turn) 0 where
  toFun t := wrap (n * t.val)
  continuous_toFun := by fun_prop
  source' := by simp
  target' := by simp

@[simp] theorem turnPath_apply (n : ℤ) (t : I) : turnPath n t = wrap (n * t.val) := rfl

theorem turnPath_zero : turnPath 0 = Path.refl (0 : Turn) := by ext; simp

theorem velocity {f g : C(Loop, Turn)} (v : ℝ)
    (h : ∀ i t, f (edge Bool i t) + wrap (v * t.val) = g (edge Bool i t)) :
    f.Homotopic g := by
  apply Parallel.homotopic (fun i s t ↦ f (edge Bool i t) + wrap (s.val * (v * t.val)))
  · intro i
    fun_prop
  · intros
    simp
  · intros
    simp
  · intros
    simp
  intro i t
  simpa only [Set.Icc.coe_one, one_mul] using h i t

theorem turn_consecutive (n : ℤ) :
    difference (turnPath (n + 1)) (turnPath n) = epsilon := by
  have h : angle.toContinuousMap.Homotopic (pair (turnPath (n + 1)) (turnPath n)) := by
    apply velocity (n + 1 / 2)
    rintro (_ | _) t
    · rw [Homeomorph.coe_toContinuousMap, angle_edge_false, pair_false, turnPath_apply,
        ← wrap_add, Int.cast_add, Int.cast_one]
      congr 1
      ring
    rw [Homeomorph.coe_toContinuousMap, angle_edge_true, pair_true, turnPath_apply,
      ← wrap_neg, ← wrap_add]
    congr 1
    ring
  rw [difference, ← hmap_homotopic h]
  rfl

theorem turn_difference (n : ℤ) :
    difference (turnPath n) (turnPath 0) = n • epsilon := by
  induction n with
  | zero => rw [difference_self, zero_zsmul]
  | succ i h =>
    rw [← difference_add _ (turnPath i), turn_consecutive, h, add_zsmul, one_zsmul, add_comm]
  | pred i h =>
    have he := turn_consecutive (-(i : ℤ) - 1)
    rw [sub_add_cancel] at he
    rw [← difference_add _ (turnPath (-(i : ℤ))), difference_flip _ (turnPath (-(i : ℤ))),
      he, h, sub_zsmul, one_zsmul, add_comm]

theorem wind_epsilon (n : ℕ) : hmap (wind n) 1 epsilon = (n : ℤ) • epsilon := by
  have h : ((wind n).comp angle.toContinuousMap).Homotopic (pair (turnPath n) (turnPath 0)) := by
    apply velocity (n / 2)
    rintro (_ | _) t
    · rw [ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap, angle_edge_false,
        wind_wrap, pair_false, turnPath_apply, ← wrap_add, Int.cast_natCast]
      congr 1
      ring
    rw [ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap, angle_edge_true, ← wrap_neg,
      wind_wrap, pair_true, turnPath_apply, ← wrap_add, Int.cast_zero]
    congr 1
    ring
  rw [epsilon, ← hmap_comp, hmap_homotopic h]
  exact turn_difference _

end TopologyByExample.CWOctagon
