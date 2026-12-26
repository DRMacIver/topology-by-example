/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Tactic.Linarith

/-!
# Coordinate tests for signed permutations

Only the individual unit vectors are needed. No assumption that they have
dense span is made, so the same statements apply to bounded families.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

/-- Contractive separating coordinates with normalized unit vectors. -/
structure Axes (E ι : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The coordinate functionals. -/
  coord : ι → E →ₗ[ℝ] ℝ
  /-- Unit vector on each axis. -/
  unit : ι → E
  bound : ∀ i x, |coord i x| ≤ ‖x‖
  norm_unit : ∀ i, ‖unit i‖ = 1
  self : ∀ i, coord i (unit i) = 1
  other : ∀ {i j}, i ≠ j → coord i (unit j) = 0
  separates : ∀ {x y}, (∀ i, coord i x = coord i y) → x = y

namespace Axes

variable {E F ι κ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {A : Axes E ι} {B : Axes F κ} {T : E ≃ₗᵢ[ℝ] F}

/-- For each nonzero matrix entry of an isometry, the corresponding
output coordinate vanishes on the kernel of the input coordinate. -/
def PreservesAxes (A : Axes E ι) (B : Axes F κ) (T : E ≃ₗᵢ[ℝ] F) : Prop :=
  ∀ i j, B.coord j (T (A.unit i)) ≠ 0 → ∀ z, A.coord i z = 0 → B.coord j (T z) = 0

theorem PreservesAxes.apply_eq (h : PreservesAxes A B T) {i : ι} {j : κ}
    (hn : B.coord j (T (A.unit i)) ≠ 0) (z : E) :
    B.coord j (T z) = A.coord i z * B.coord j (T (A.unit i)) := by
  have he := h i j hn (z - A.coord i z • A.unit i) (by simp [A.self])
  rw [map_sub, map_smul, map_sub, map_smul, smul_eq_mul, sub_eq_zero] at he
  exact he

theorem PreservesAxes.inverse (h : PreservesAxes A B T) {i : ι} {j : κ}
    (hn : B.coord j (T (A.unit i)) ≠ 0) :
    A.coord i (T.symm (B.unit j)) * B.coord j (T (A.unit i)) = 1 := by
  rw [← h.apply_eq hn, T.apply_symm_apply, B.self]

theorem PreservesAxes.abs_eq (h : PreservesAxes A B T) {i : ι} {j : κ}
    (hn : B.coord j (T (A.unit i)) ≠ 0) :
    |B.coord j (T (A.unit i))| = 1 := by
  refine le_antisymm ((B.bound _ _).trans_eq ((T.norm_map _).trans (A.norm_unit _))) ?_
  have he := (A.bound i (T.symm (B.unit j))).trans_eq
    ((T.symm.norm_map _).trans (B.norm_unit _))
  have hle := mul_le_mul_of_nonneg_right he (abs_nonneg (B.coord j (T (A.unit i))))
  rwa [← abs_mul, h.inverse hn, abs_one, one_mul] at hle

theorem exists_coord (A : Axes E ι) {x : E} (hx : ‖x‖ = 1) : ∃ i, A.coord i x ≠ 0 := by
  by_contra! h
  have he : x = 0 := A.separates fun i ↦ (h i).trans (map_zero _).symm
  simp [he] at hx

theorem PreservesAxes.unique (h : PreservesAxes A B T) {i : ι} {j k : κ}
    (hj : B.coord j (T (A.unit i)) ≠ 0) (hk : B.coord k (T (A.unit i)) ≠ 0) : j = k := by
  by_contra he
  have hs := h.apply_eq hk (T.symm (B.unit j))
  rw [T.apply_symm_apply, B.other (Ne.symm he)] at hs
  have hi := (mul_eq_zero.mp hs.symm).resolve_right hk
  have heq := h.inverse hj
  rw [hi, zero_mul] at heq
  exact zero_ne_one heq

end Axes

end TopologyByExample.Banach
