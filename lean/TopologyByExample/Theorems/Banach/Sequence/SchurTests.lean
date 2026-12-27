/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.LpDual
public import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Normed.Module.HahnBanach

/-!
# Weak-star tests on an ℓ¹ sum

A family of contractive functionals on the summands defines a
functional on the ℓ¹ sum. Its value on each fixed vector depends
continuously on the family in the product weak-star topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Set Topology
open scoped ENNReal

namespace TopologyByExample.Banach.Schur

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)]

/-- The dual unit ball with its weak-star topology. -/
abbrev Ball (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] :=
  ↥(WeakDual.toStrongDual ⁻¹' closedBall (0 : StrongDual ℝ V) 1)

/-- The tests on an ℓ¹ sum form the product of weak-star unit balls. -/
abbrev Tests (E : ι → Type*) [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)] :=
  ∀ i, Ball (E i)

variable (a : Tests E) (x : lp E 1)

/-- The duality test in one coordinate is bounded by the coordinate norm. -/
theorem bound (i : ι) : ‖(a i).val (x i)‖ ≤ ‖x i‖ := by
  have ha : ‖(a i).val.toStrongDual‖ ≤ 1 := mem_closedBall_zero_iff.mp (a i).property
  exact ((a i).val.toStrongDual.le_opNorm _).trans
    (mul_le_of_le_one_left (norm_nonneg _) ha)

/-- Evaluation of a family of dual unit vectors on the ℓ¹ sum. -/
def test : lp E 1 →L[ℝ] ℝ :=
  let v : lp (fun i ↦ StrongDual ℝ (E i)) ∞ :=
    ⟨fun i ↦ (a i).val.toStrongDual, memℓp_infty_iff.mpr
      ⟨1, by rintro _ ⟨i, rfl⟩; exact mem_closedBall_zero_iff.mp (a i).property⟩⟩
  lpDualPairing E 1 ∞ v

/-- Evaluation amounts to summing the coordinate tests. -/
theorem test_apply : test a x = ∑' i, (a i).val (x i) := rfl

omit [∀ i, NormedSpace ℝ (E i)] in
/-- The coordinate norms sum to the norm of the family. -/
theorem hasSum_norm : HasSum (fun i ↦ ‖x i‖) ‖x‖ := by
  simpa only [ENNReal.toReal_one, Real.rpow_one] using
    lp.hasSum_norm (p := 1) (by simp) x

/-- A fixed ℓ¹ vector gives a continuous function on the product of dual balls. -/
theorem continuous_test : Continuous (fun b : Tests E ↦ test b x) := by
  simp_rw [test_apply]
  exact continuous_tsum (fun i ↦ WeakDual.continuous_eval (continuous_apply i).subtypeVal (x i))
    (hasSum_norm x).summable (fun i b ↦ bound b x i)

/-- One can attain the full norm while keeping a prescribed finite set
of coordinates fixed, up to twice their total mass. -/
theorem exists_test_agree (s : Finset ι) :
    ∃ b : Tests E, (∀ i ∈ s, b i = a i) ∧
      ‖x‖ ≤ test b x + 2 * ∑ i ∈ s, ‖x i‖ := by
  classical
  choose u hu hu' using fun i ↦ exists_dual_vector'' ℝ (x i)
  let b : Tests E := fun i ↦ if i ∈ s then a i
    else ⟨(u i).toWeakDual, mem_closedBall_zero_iff.mpr (hu i)⟩
  refine ⟨b, fun i hi ↦ ite_eq_left hi, ?_⟩
  have hs : Summable (fun i ↦ (b i).val (x i)) :=
    .of_norm_bounded (hasSum_norm x).summable (bound b x)
  have h (i : ι) (hi : i ∉ s) : ‖x i‖ - (b i).val (x i) = 0 := by
    dsimp [b]
    rw [ite_eq_right hi]
    exact sub_eq_zero.mpr (hu' i).symm
  rw [← sub_le_iff_le_add', test_apply, ← (hasSum_norm x).tsum_eq,
    ← (hasSum_norm x).summable.tsum_sub hs, tsum_eq_sum h, Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ ↦ ?_
  have h' := bound b x i
  rw [Real.norm_eq_abs] at h'
  linarith [(abs_le.mp h').1]

end TopologyByExample.Banach.Schur
