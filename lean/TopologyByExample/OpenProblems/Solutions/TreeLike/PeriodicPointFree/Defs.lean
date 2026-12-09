/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
public import Mathlib.NumberTheory.Primorial
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.OpenProblems.Solutions.TreeLike.InducedMap

/-!
# The base continuum: an inverse limit of folds of varying degree

The fold `fold : ℝ → ℝ` is the even `2`-periodic function equal to `|y|` on `[-1, 1]`, written as
`arccos (cos (π y)) / π`. For `n : ℕ`, `gfold n` is the self-map `s ↦ fold (n s)` of the unit
interval; these maps compose multiplicatively (`gfold_comp`), by the Chebyshev identity
`cos (n θ) = T_n (cos θ)`.

The base continuum `Base` is the inverse limit of copies of the unit interval with bonding maps
`gfold (deg i)`, where `deg i` is the primorial of `i + 3` (an even number whose odd part is
squarefree and contains every odd prime up to `i + 3`). The fold `gfold 2` commutes with every
bonding map and induces the self-map `gmap` of `Base`; `e` is the constant thread `0`.

This is the base of the construction, in the style of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), §2 (read
directly), where a fixed degree is used. The varying degrees are the agents' own choice.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- The even `2`-periodic fold, equal to `|y|` on `[-1, 1]`. -/
def fold (y : ℝ) : ℝ := arccos (cos (π * y)) / π

/-- The fold is continuous. -/
theorem continuous_fold : Continuous fold := by
  unfold fold
  fun_prop

/-- The fold takes values in the unit interval. -/
theorem fold_mem_unitInterval (y : ℝ) : fold y ∈ unitInterval := by
  constructor
  · exact div_nonneg (arccos_nonneg _) pi_pos.le
  · rw [fold, div_le_one pi_pos]
    exact arccos_le_pi _

/-- The defining identity of the fold: `cos (π fold y) = cos (π y)`. -/
theorem cos_pi_mul_fold (y : ℝ) : cos (π * fold y) = cos (π * y) := by
  rw [fold, mul_div_cancel₀ _ pi_pos.ne', cos_arccos (neg_one_le_cos _) (cos_le_one _)]

/-- A value of the fold is determined by `cos (π ·)` of its argument. -/
theorem fold_eq_of_cos_eq {y z : ℝ} (h : cos (π * y) = cos (π * z)) : fold y = fold z := by
  rw [fold, fold, h]

/-- The fold of `n` times a fold is the fold of `n` times the argument. -/
theorem fold_natCast_mul_fold (n : ℕ) (y : ℝ) : fold (n * fold y) = fold (n * y) := by
  apply fold_eq_of_cos_eq
  have h1 := Polynomial.Chebyshev.T_real_cos (π * fold y) (n : ℤ)
  have h2 := Polynomial.Chebyshev.T_real_cos (π * y) (n : ℤ)
  rw [cos_pi_mul_fold] at h1
  push_cast at h1 h2
  rw [show π * (n * fold y) = n * (π * fold y) by ring,
    show π * (n * y) = n * (π * y) by ring, ← h1, ← h2]

/-- The fold of degree `n` on the unit interval: `s ↦ fold (n s)`. -/
def gfold (n : ℕ) : C(unitInterval, unitInterval) where
  toFun s := ⟨fold (n * s), fold_mem_unitInterval _⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_fold.comp (continuous_const.mul continuous_subtypeVal)

@[simp] theorem coe_gfold (n : ℕ) (s : unitInterval) : (gfold n s : ℝ) = fold (n * s) := rfl

/-- Folds compose multiplicatively. -/
theorem gfold_comp (m n : ℕ) (s : unitInterval) : gfold m (gfold n s) = gfold (m * n) s := by
  apply Subtype.ext
  simp only [coe_gfold]
  rw [fold_natCast_mul_fold, Nat.cast_mul, mul_assoc]

/-- Folds commute. -/
theorem gfold_comm (m n : ℕ) (s : unitInterval) : gfold m (gfold n s) = gfold n (gfold m s) := by
  rw [gfold_comp, gfold_comp, mul_comm]

/-- The fold is the identity on the unit interval. -/
theorem fold_of_mem {s : ℝ} (hs : s ∈ unitInterval) : fold s = s := by
  rw [fold, arccos_cos (mul_nonneg pi_pos.le hs.1) (by nlinarith [pi_pos, hs.2]),
    mul_div_cancel_left₀ _ pi_pos.ne']

/-- The degree of the `i`-th bonding map: the primorial of `i + 3`. -/
def deg (i : ℕ) : ℕ := primorial (i + 3)

/-- The total degree `N i = deg 0 * ⋯ * deg (i - 1)` of the composite bond from level `i` to
level `0`. -/
def N : ℕ → ℕ
  | 0 => 1
  | i + 1 => N i * deg i

/-- The degree of the composite bond from level `j + d` down to level `j`. -/
def Nrel (j d : ℕ) : ℕ := ∏ k ∈ Finset.range d, deg (j + k)

theorem N_add (j d : ℕ) : N (j + d) = N j * Nrel j d := by
  induction d with
  | zero => simp [Nrel]
  | succ d ih =>
    rw [← add_assoc, N, ih, Nrel, Nrel, Finset.prod_range_succ, mul_assoc]

theorem N_eq_Nrel (i : ℕ) : N i = Nrel 0 i := by
  simpa [N] using N_add 0 i

/-- The `i`-th bonding map, from level `i + 1` to level `i`. -/
def bond (i : ℕ) : C(unitInterval, unitInterval) := gfold (deg i)

/-- The base continuum: the inverse limit of unit intervals with the bonds `gfold (deg i)`. -/
abbrev Base : Type := Limit (X := fun _ : ℕ ↦ unitInterval) bond

/-- The self-map of the base induced by the fold `gfold 2` at every level. -/
def gmap : C(Base, Base) :=
  levelMap bond (fun _ ↦ gfold 2) fun _ _ ↦ gfold_comm _ _ _

/-- The coordinates of `gmap`. -/
theorem gmap_apply (x : Base) (i : ℕ) : (gmap x).val i = gfold 2 (x.val i) := rfl

/-- The fold vanishes at `0`. -/
theorem fold_zero : fold 0 = 0 := by simp [fold]

/-- The constant thread `0`, the distinguished endpoint of the base. -/
def e : Base :=
  ⟨fun _ ↦ 0, fun i ↦ Subtype.ext (by simp [bond, fold_zero])⟩

/-- Coordinates of a thread are related by the composite bonds. -/
theorem coord_eq_gfold_Nrel (x : Base) (j d : ℕ) :
    x.val j = gfold (Nrel j d) (x.val (j + d)) := by
  induction d with
  | zero =>
    apply Subtype.ext
    simp only [Nrel, Finset.range_zero, Finset.prod_empty, add_zero, coe_gfold, Nat.cast_one,
      one_mul]
    exact (fold_of_mem (x.val j).property).symm
  | succ d ih =>
    rw [ih, Nrel, Nrel, Finset.prod_range_succ, ← gfold_comp, ← add_assoc]
    congr 1
    exact (x.property (j + d)).symm

/-- Coordinate `0` of a thread is the fold of total degree of coordinate `i`. -/
theorem coord_zero_eq_gfold (x : Base) (i : ℕ) : x.val 0 = gfold (N i) (x.val i) := by
  simpa [N_eq_Nrel] using coord_eq_gfold_Nrel x 0 i

/-- The threads with coordinate `0` equal to `0`. -/
def E : Set Base := {x | (x.val 0 : ℝ) = 0}

/-- The threads with coordinate `0` equal to `1 / 2`. -/
def A : Set Base := {x | (x.val 0 : ℝ) = 1 / 2}

end TopologyByExample.TreeLike.PeriodicPointFree
