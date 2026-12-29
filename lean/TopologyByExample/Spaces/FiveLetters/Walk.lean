/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Circle
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Walking around a lifted core

Lifting the real angular coordinate gives a continuous parametrisation
starting at each sheet. Following the two semicircles shows that adding
an integer acts on the initial letter by a power of the permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters.Circle

open CWOctagon CWOctagon.Bridge

variable (g : Perm Letter) (s : Letter)

theorem exists_walk :
    ∃ F : C(ℝ, Cover g), F 0 = left s ∧ proj g ∘ F = wrap :=
  ((covering g).existsUnique_continuousMap_lifts wrap 0 (left s) rfl).exists

/-- The lift of the angular coordinate starting on the indicated sheet. -/
def walk : C(ℝ, Cover g) := Classical.choose (exists_walk g s)

@[simp] theorem walk_zero : walk g s 0 = left s :=
  (Classical.choose_spec (exists_walk g s)).1

@[simp] theorem proj_walk (t : ℝ) : proj g (walk g s t) = wrap t :=
  congrFun (Classical.choose_spec (exists_walk g s)).2 t

theorem positive_half (t : I) : walk g s (t.val / 2) = arc g s false t := by
  refine congrFun ((covering g).eq_of_comp_eq
    (g₁ := fun u : I ↦ walk g s (u.val / 2)) (by fun_prop)
    (arc g s false).continuous ?_ 0 ?_) t
  · funext u
    rw [comp_apply, comp_apply, proj_walk, proj_arc, angle_edge_false]
  · simp

theorem opposite_half (t : I) : walk g s (1 - t.val / 2) = arc g (g s) true t := by
  refine congrFun ((covering g).eq_of_comp_eq
    (g₁ := fun u : I ↦ walk g s (1 - u.val / 2)) (by fun_prop)
    (arc g (g s) true).continuous ?_ 1 ?_) t
  · funext u
    rw [comp_apply, comp_apply, proj_walk, proj_arc, angle_edge_true,
      wrap_sub, wrap_one, zero_sub]
  · rw [show (1 : ℝ) - (1 : I).val / 2 = (1 : I).val / 2 by norm_num,
      positive_half, arc_one, arc_one]
    exact congrArg right (g.symm_apply_apply s).symm

@[simp] theorem walk_one : walk g s 1 = left (g s) := by
  simpa using opposite_half g s 0

theorem walk_turn (t : ℝ) : walk g s (t + 1) = walk g (g s) t := by
  refine congrFun ((covering g).eq_of_comp_eq
    (g₁ := fun u : ℝ ↦ walk g s (u + 1)) (by fun_prop)
    (walk g (g s)).continuous ?_ 0 ?_) t
  · funext u
    rw [comp_apply, comp_apply, proj_walk, proj_walk, wrap_add, wrap_one, add_zero]
  · simp

theorem walk_nat (t : ℝ) (n : ℕ) : walk g s (t + n) = walk g ((g ^ n) s) t := by
  induction n generalizing s with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc, walk_turn, pow_succ, Perm.mul_apply]
    exact ih (g s)

theorem walk_int (t : ℝ) (q : ℤ) : walk g s (t + q) = walk g ((g ^ q) s) t := by
  cases q with
  | ofNat n => simpa using walk_nat g s t n
  | negSucc n =>
    have h := walk_nat g ((g ^ (n + 1))⁻¹ s) (t - ↑(n + 1 : ℕ)) (n + 1)
    rw [sub_add_cancel, ← Perm.mul_apply, mul_inv_cancel, Perm.one_apply] at h
    rw [show Int.negSucc n = -↑(n + 1 : ℕ) by omega, Int.cast_neg, Int.cast_natCast,
      zpow_neg, zpow_natCast, ← sub_eq_add_neg]
    exact h.symm

end TopologyByExample.FiveLetters.Circle
