/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAction
public import Mathlib.Analysis.InnerProductSpace.LinearMap
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Difference quotients of orthogonal orbits

Difference quotients of a Lipschitz orbit are uniformly bounded on each
bounded set of directions. Their addition rule involves translation by
a vector tending to zero. This correction disappears in the weak limit
by moving it to the test vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach.IsometricRepresentation

variable {K V : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K] [NormedAddCommGroup V]
  [InnerProductSpace ℝ V]

/-- Bounded weak convergence allows a test vector varying continuously
in the norm topology. -/
theorem tendsto_inner_of_weak {ι : Type*} {F : Filter ι} {f g : ι → V} {x y : V} {B : ℝ}
    (hf : Tendsto f F (𝓝 x)) (hg : ∀ w, Tendsto (fun i ↦ ⟪w, g i⟫_ℝ) F (𝓝 ⟪w, y⟫_ℝ))
    (hb : ∀ i, ‖g i‖ ≤ B) : Tendsto (fun i ↦ ⟪f i, g i⟫_ℝ) F (𝓝 ⟪x, y⟫_ℝ) := by
  have ht : Tendsto (fun i ↦ ⟪f i - x, g i⟫_ℝ) F (𝓝 0) := by
    refine squeeze_zero_norm (fun i ↦ (abs_real_inner_le_norm _ _).trans
      (mul_le_mul_of_nonneg_left (hb i) (norm_nonneg _))) ?_
    simpa only [sub_self, norm_zero, zero_mul] using
      (hf.sub (tendsto_const_nhds (x := x))).norm.mul_const B
  simpa only [inner_sub_left, sub_add_cancel, zero_add] using ht.add (hg x)

variable (U : IsometricRepresentation K V)

omit [NormedSpace ℝ K] in
/-- Move an orthogonal translation to the test vector. -/
theorem inner_act (t : K) (x y : V) : ⟪x, U.act t y⟫_ℝ = ⟪U.act (-t) x, y⟫_ℝ := by
  have hi : ∀ x y, ⟪U.act t x, U.act t y⟫_ℝ = ⟪x, y⟫_ℝ :=
    (LinearMap.norm_map_iff_inner_map_map (U.act t)).mp (U.norm_act t)
  rw [← hi (U.act (-t) x), ← U.add_act, add_neg_cancel, U.zero_act]

/-- The difference quotient along a given direction, with step 1/(n+1). -/
def difference (v : V) (x : K) (n : ℕ) : V :=
  ((n : ℝ) + 1) • (U.act (((n : ℝ) + 1)⁻¹ • x) v - v)

theorem norm_difference_le {v : V} {B : ℝ} (h : ∀ x, ‖U.act x v - v‖ ≤ B * ‖x‖)
    (x : K) (n : ℕ) : ‖U.difference v x n‖ ≤ B * ‖x‖ := by
  have hp : 0 < (n : ℝ) + 1 := by positivity
  rw [difference, norm_smul_of_nonneg hp.le]
  refine (mul_le_mul_of_nonneg_left (h _) hp.le).trans_eq ?_
  rw [norm_smul_of_nonneg (inv_nonneg.mpr hp.le), mul_left_comm, ← mul_assoc ((n : ℝ) + 1),
    mul_inv_cancel₀ hp.ne', one_mul]

theorem difference_add (v : V) (x y : K) (n : ℕ) :
    U.difference v (x + y) n = U.difference v x n +
      U.act (((n : ℝ) + 1)⁻¹ • x) (U.difference v y n) := by
  simp only [difference, map_smul, map_sub, ← smul_add,
    sub_add_sub_cancel']
  rw [smul_add, U.add_act]

/-- Translations by vectors tending to zero do not change the weak
limit of a bounded family. -/
theorem tendsto_inner_act {F : Filter ℕ} (hF : F ≤ atTop) {g : ℕ → V} {y : V} {B : ℝ}
    (hg : ∀ w, Tendsto (fun i ↦ ⟪w, g i⟫_ℝ) F (𝓝 ⟪w, y⟫_ℝ)) (hb : ∀ i, ‖g i‖ ≤ B)
    (w : V) (x : K) :
    Tendsto (fun n : ℕ ↦ ⟪w, U.act (((n : ℝ) + 1)⁻¹ • x) (g n)⟫_ℝ) F (𝓝 ⟪w, y⟫_ℝ) := by
  simp only [U.inner_act]
  refine tendsto_inner_of_weak ?_ hg hb
  have ht : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 1)⁻¹) F (𝓝 0) := by
    rw [show (fun n : ℕ ↦ ((n : ℝ) + 1)⁻¹) = (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) from
      funext fun _ ↦ (one_div _).symm]
    exact tendsto_one_div_add_atTop_nhds_zero_nat.mono_left hF
  have hx : Tendsto (fun n : ℕ ↦ -(((n : ℝ) + 1)⁻¹ • x)) F (𝓝 0) := by
    simpa only [zero_smul, neg_zero] using (ht.smul_const x).neg
  simpa only [U.zero_act, Function.comp_def] using ((U.continuous_act w).tendsto 0).comp hx

end TopologyByExample.Banach.IsometricRepresentation
