/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Angles
import TopologyByExample.Theorems.CWCompact1D

/-!
# Maps from the two-edge circle

Each cuff of the theta graph and each nonzero power map of the circle
is cellular and induces an injection on fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Bridge

theorem Paved.homeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {d : X → ℕ}
    (h : Paved d) (e : X ≃ₜ Y) : Paved (d ∘ e.symm) := by
  obtain ⟨ι, hι, t, ht⟩ := h
  let T (i : ι) := (t i).embed (e := d ∘ e.symm) e.toContinuousMap e.injective
    fun x ↦ congrArg d (e.symm_apply_apply x)
  have he (i : ι) : (T i).piece.cell = e '' (t i).piece.cell := by
    rw [FixedPointIndex.Piece.cell, FixedPointIndex.Piece.cell, image_image]
    rfl
  refine ⟨ι, hι, T, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  simp only [he, e.injective.mem_set_image]
  exact ht x

/-- The vertices correspond to zero and half a turn. -/
def circleLevel : Turn → ℕ := dim Bool ∘ angle.symm

theorem circle_paved : Paved circleLevel := (Parallel.paved Bool).homeo angle

theorem circle_level_zero : circleLevel 0 = 0 := by
  rw [circleLevel, comp_apply, ← angle_first, Homeomorph.symm_apply_apply]
  rfl

theorem circle_level_half : circleLevel half = 0 := by
  rw [circleLevel, comp_apply, ← angle_last, Homeomorph.symm_apply_apply]
  rfl

theorem circle_level_le (x : Turn) : circleLevel x ≤ 1 := by
  unfold circleLevel
  rw [comp_apply]
  cases angle.symm x <;> simp [dim, level]

theorem circle_aspherical : AsphericalSpace Turn :=
  (CWComplexes.asphericalSpace_iff_of_homotopyEquiv angle.toHomotopyEquiv).mp
    (Parallel.aspherical Bool)

theorem circle_path : PathConnectedSpace Turn :=
  angle.surjective.pathConnectedSpace angle.continuous

/-- Include the indicated two-edge circle. -/
def gamma (i : Fin 3) : C(Turn, Theta) := (cuff i).comp angle.symm.toContinuousMap

theorem gamma_level (i : Fin 3) (x : Turn) : dim _ (gamma i x) = circleLevel x :=
  cuff_dim _ _

theorem gamma_incompressible (i : Fin 3) : Incompressible (gamma i) :=
  (cuff_incompressible i).comp (.homeo angle.symm)

@[simp] theorem gamma_zero (i : Fin 3) : gamma i 0 = left () := by
  rw [gamma, ContinuousMap.comp_apply, ← angle_first]
  exact congrArg (cuff i) (angle.symm_apply_apply _)

@[simp] theorem gamma_half (i : Fin 3) : gamma i half = right () := by
  rw [gamma, ContinuousMap.comp_apply, ← angle_last]
  exact congrArg (cuff i) (angle.symm_apply_apply _)

@[simp]
theorem gamma_angle (i : Fin 3) (x : Loop) : gamma i (angle x) = cuff i x :=
  congrArg (cuff i) (angle.symm_apply_apply _)

/-- The covering of the circle winding n times. -/
def wind (n : ℕ) : C(Turn, Turn) := ⟨fun x ↦ n • x, continuous_const_smul n⟩

theorem wind_cover {n : ℕ} (hn : 0 < n) : IsCoveringMap (wind n) := by
  have : NeZero n := ⟨hn.ne'⟩
  exact (AddCircle.isAddQuotientCoveringMap_nsmul_of_ne_zero (1 : ℝ) n).isCoveringMap

@[simp] theorem wind_zero (n : ℕ) : wind n 0 = 0 := smul_zero n

theorem wind_wrap (n : ℕ) (x : ℝ) : wind n (wrap x) = wrap (n * x) := by
  rw [← nsmul_eq_mul]
  exact (AddCircle.coe_nsmul (1 : ℝ)).symm

theorem wind_half (n : ℕ) : wind n half = 0 ∨ wind n half = half := by
  induction n with
  | zero => exact Or.inl (zero_nsmul _)
  | succ n ih =>
    change n • half = 0 ∨ n • half = half at ih
    change (n + 1) • half = _ ∨ (n + 1) • half = _
    rw [succ_nsmul]
    rcases ih with h | h
    · exact Or.inr (by rw [h, zero_add])
    exact Or.inl (by rw [h]; exact add_eq_zero_iff_eq_neg.mpr neg_half.symm)

theorem wind_level (n : ℕ) (x : Turn) : circleLevel (wind n x) ≤ circleLevel x := by
  obtain ⟨x, rfl⟩ := angle.surjective x
  rw [show circleLevel (angle x) = dim Bool x from congrArg _ (angle.symm_apply_apply x)]
  cases x with
  | left => rw [angle_first, wind_zero, circle_level_zero]; exact Nat.zero_le _
  | right =>
    rw [angle_last]
    rcases wind_half n with h | h
    · rw [h, circle_level_zero]; exact Nat.zero_le _
    rw [h, circle_level_half]; exact Nat.zero_le _
  | mid => exact circle_level_le _

end TopologyByExample.CWOctagon
