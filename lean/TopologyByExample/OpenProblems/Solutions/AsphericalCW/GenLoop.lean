/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Null-homotopies of cells relative to their boundaries

In a simply connected aspherical space, every map from a closed cell that is constant on its
boundary is homotopic relative to that boundary to the constant map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

private abbrev ClosedCell (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

/-- The sup-norm unit ball is the affine image of the unit cube. -/
private noncomputable def cubeToCell (n : ℕ) : (Fin n → I) ≃ₜ ClosedCell n where
  toFun x := ⟨fun i ↦ 2 * (x i : ℝ) - 1, by
    rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    rw [Real.norm_eq_abs, abs_le]
    have hi := (x i).property
    exact ⟨by linarith [hi.1], by linarith [hi.2]⟩⟩
  invFun x i := ⟨(x.val i + 1) / 2, by
    have hx : ‖x.val‖ ≤ 1 := by
      simpa only [mem_closedBall, dist_zero_right] using x.property
    have hi := (pi_norm_le_iff_of_nonneg zero_le_one).mp hx i
    rw [Real.norm_eq_abs, abs_le] at hi
    exact ⟨by linarith [hi.1], by linarith [hi.2]⟩⟩
  left_inv x := by
    funext i
    apply Subtype.ext
    dsimp
    ring
  right_inv x := by
    apply Subtype.ext
    funext i
    dsimp
    ring
  continuous_toFun := by fun_prop
  continuous_invFun := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    exact (((continuous_apply i).comp continuous_subtypeVal).add continuous_const).div_const 2

private theorem cubeToCell_boundary {n : ℕ} (x : Fin n → I) :
    x ∈ Cube.boundary (Fin n) ↔ (cubeToCell n x).val ∈ sphere (0 : Fin n → ℝ) 1 := by
  have hn : ‖(cubeToCell n x).val‖ ≤ 1 := by
    simpa only [mem_closedBall, dist_zero_right] using (cubeToCell n x).property
  rw [mem_sphere, dist_zero_right, le_antisymm_iff, and_iff_right hn, ← not_lt,
    pi_norm_lt_iff zero_lt_one]
  simp only [Cube.boundary, mem_ofPred_eq, not_forall, not_lt]
  apply exists_congr
  intro i
  change x i = 0 ∨ x i = 1 ↔ 1 ≤ ‖2 * (x i : ℝ) - 1‖
  rw [Real.norm_eq_abs, le_abs]
  constructor
  · rintro (hi | hi) <;> norm_num [hi]
  · rintro (hi | hi)
    · right
      apply Subtype.ext
      change (x i : ℝ) = 1
      linarith [(x i).property.2]
    · left
      apply Subtype.ext
      change (x i : ℝ) = 0
      linarith [(x i).property.1]

private theorem subsingleton_homotopyGroup {Y : Type*} [TopologicalSpace Y]
    [SimplyConnectedSpace Y] [AsphericalSpace Y] (n : ℕ) (y : Y) :
    Subsingleton (HomotopyGroup.Pi n Y y) := by
  rcases n with _ | _ | n
  · exact HomotopyGroup.pi0EquivZerothHomotopy.injective.subsingleton
  · exact HomotopyGroup.pi1EquivFundamentalGroup.injective.subsingleton
  · exact AsphericalSpace.out y _ (by omega)

/-- A closed cell map with constant boundary is null-homotopic relative to its boundary. -/
theorem contract_cell {Y : Type*} [TopologicalSpace Y] [SimplyConnectedSpace Y] [AsphericalSpace Y]
    {n : ℕ} (f : C(↥(closedBall (0 : Fin n → ℝ) 1), Y)) (y : Y)
    (h : ∀ x : ↥(sphere (0 : Fin n → ℝ) 1), f ⟨x.val, sphere_subset_closedBall x.property⟩ = y) :
    ∃ G : C(↥(closedBall (0 : Fin n → ℝ) 1), C(I, Y)),
      (∀ x, G x 0 = f x) ∧ (∀ x, G x 1 = y) ∧
      ∀ x : ↥(sphere (0 : Fin n → ℝ) 1),
        G ⟨x.val, sphere_subset_closedBall x.property⟩ = ContinuousMap.const I y := by
  let e := cubeToCell n
  let p : GenLoop (Fin n) Y y := ⟨f.comp e.toContinuousMap, fun x hx ↦
    h ⟨(e x).val, (cubeToCell_boundary x).mp hx⟩⟩
  let q : GenLoop (Fin n) Y y := GenLoop.const
  have hpq : (⟦p⟧ : HomotopyGroup.Pi n Y y) = ⟦q⟧ :=
    (subsingleton_homotopyGroup n y).elim _ _
  obtain ⟨H⟩ : GenLoop.Homotopic p q := Quotient.exact hpq
  let K : C(ClosedCell n × I, Y) := ⟨fun z ↦ H (z.2, e.symm z.1), by fun_prop⟩
  refine ⟨K.curry, ?_, ?_, ?_⟩
  · intro x
    change H (0, e.symm x) = f x
    rw [H.apply_zero]
    simp [p]
  · intro x
    exact H.apply_one (e.symm x)
  · intro x
    let a : ClosedCell n := ⟨x.val, sphere_subset_closedBall x.property⟩
    have ha : e.symm a ∈ Cube.boundary (Fin n) := by
      apply (cubeToCell_boundary (e.symm a)).mpr
      change (e (e.symm a)).val ∈ sphere _ _
      simp [a]
    ext t
    exact H.eq_snd t ha

end TopologyByExample.AsphericalCW
