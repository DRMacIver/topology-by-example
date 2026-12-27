/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.PowerAction
public import TopologyByExample.Theorems.Banach.Covariant.LpPermutation
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Weighted orbit maps of product groups

Act by the left regular representation of each factor on its own copy
of ℓ². The orbit of a weighted family of unit vectors at the identity
records each coordinate separately. Distances are invariant under
simultaneous left translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.Banach.UniformlyBoundedAction

variable (G : Type*) [Group G]

/-- The real left regular action. -/
def regular : UniformlyBoundedAction G (Vectors G ℝ 2) where
  act :=
    { toFun := fun g ↦ (lpReindex (by simp) (Equiv.mulLeft g)).toLinearEquiv
      map_one' := by
        apply LinearEquiv.ext
        intro x
        ext t
        change x ((1 : G)⁻¹ * t) = x t
        rw [inv_one, one_mul]
      map_mul' := by
        intro g h
        apply LinearEquiv.ext
        intro x
        ext t
        change x ((g * h)⁻¹ * t) = x (h⁻¹ * (g⁻¹ * t))
        rw [mul_inv_rev, mul_assoc] }
  bound := 1
  bound_pos := zero_lt_one
  norm_act_le g x := by
    rw [one_mul]
    exact (LinearIsometryEquiv.norm_map
      (lpReindex (by simp) (Equiv.mulLeft g)) x).le

variable {G} {ι : Type*} [DecidableEq G]

theorem regular_single (g : G) (r : ℝ) :
    (regular G).act g (lp.single 2 1 r) = lp.single 2 g r := by
  ext t
  change (lp.single (E := fun _ : G ↦ ℝ) 2 1 r) (g⁻¹ * t) = _
  simp [lp.single_apply, Pi.single_apply, inv_mul_eq_one, eq_comm]

variable (G) in
/-- The family of identity vectors with prescribed weights. -/
def marked (a : Vectors ι ℝ 2) : Vectors ι (Vectors G ℝ 2) 2 :=
  ⟨fun i ↦ lp.single 2 1 (a i), (lp.memℓp a).mono' fun i ↦
    (lp.norm_single (E := fun _ : G ↦ ℝ) (p := 2) (by simp) 1 (a i)).le⟩

/-- A family of group elements encodes the position of one point mass in each coordinate. -/
def weightedOrbit (a : Vectors ι ℝ 2) (g : ι → G) : Vectors ι (Vectors G ℝ 2) 2 :=
  ((regular G).power ι 2).act g (marked G a)

theorem weightedOrbit_apply (a : Vectors ι ℝ 2) (g : ι → G) (i : ι) :
    weightedOrbit a g i = lp.single 2 (g i) (a i) :=
  regular_single _ _

theorem le_dist_weightedOrbit (a : Vectors ι ℝ 2) {g h : ι → G} {i : ι}
    (hi : g i ≠ h i) : ‖a i‖ ≤ dist (weightedOrbit a g) (weightedOrbit a h) := by
  rw [dist_eq_norm]
  refine le_trans ?_ (lp.norm_apply_le_norm (by simp) _ i)
  refine le_trans ?_ (lp.norm_apply_le_norm (by simp) _ (g i))
  change ‖a i‖ ≤ ‖weightedOrbit a g i (g i) - weightedOrbit a h i (g i)‖
  simp [weightedOrbit_apply, Pi.single_eq_of_ne hi]

theorem dist_weightedOrbit_mul (a : Vectors ι ℝ 2) (g x y : ι → G) :
    dist (weightedOrbit a (g * x)) (weightedOrbit a (g * y)) =
      dist (weightedOrbit a x) (weightedOrbit a y) := by
  let π := (regular G).power ι 2
  let u := weightedOrbit a x - weightedOrbit a y
  have h := π.norm_act_le g u
  have h' := π.le_bound_mul_norm_act g u
  rw [show π.bound = 1 from rfl, one_mul] at h h'
  rw [dist_eq_norm, dist_eq_norm, weightedOrbit, weightedOrbit,
    map_mul, map_mul, mul_apply_eq_comp, mul_apply_eq_comp, ← map_sub]
  exact le_antisymm h h'

end TopologyByExample.Banach.UniformlyBoundedAction
