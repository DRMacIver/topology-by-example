/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Dense
public import TopologyByExample.Theorems.Banach.PeriodicFour.Signal
public import TopologyByExample.Theorems.Banach.Reflexivity.UniformConvex

/-!
# Asymmetric weak limits in a reflexive space with dense sphere orbit

Complete the periodic sequences for the fourth-power mean norm.
Clarkson's inequality passes to the completion and gives reflexivity.
The normalized stretched patterns are weakly null unit vectors. The
distances from the constant unit vector to these patterns and to their
negatives are two distinct constants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour

open Filter Topology UniformSpace

/-- The fourth-power Clarkson inequality persists under completion. -/
theorem clarkson_four_completion (x y : Completion PeriodicFour) :
    ‖x + y‖ ^ 4 + ‖x - y‖ ^ 4 ≤ 8 * (‖x‖ ^ 4 + ‖y‖ ^ 4) := by
  induction x, y using Completion.induction_on₂ with
  | hp => apply isClosed_le <;> fun_prop
  | ih x y =>
    simpa only [← Completion.coe_add, ← Completion.coe_sub, Completion.norm_coe]
      using clarkson_four x y

/-- The completion of the periodic fourth-power mean space is uniformly convex. -/
instance : UniformConvexSpace (Completion PeriodicFour) :=
  uniformConvexSpace_of_clarkson_four clarkson_four_completion

/-- The completion of the periodic fourth-power mean space is reflexive. -/
theorem isReflexive_completion : IsReflexive (Completion PeriodicFour) :=
  isReflexive_of_uniformConvexSpace _

/-- Normalize the stretched patterns inside the completion. -/
def unitSignal (k : ℕ) : Completion PeriodicFour :=
  ‖seed‖⁻¹ • (signal k : Completion PeriodicFour)

@[simp]
theorem norm_unitSignal (k : ℕ) : ‖unitSignal k‖ = 1 := by
  rw [unitSignal, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr norm_seed_pos),
    Completion.norm_coe, signal, norm_stretch, inv_mul_cancel₀ norm_seed_pos.ne']

/-- The normalized signals in the completion converge weakly to zero. -/
theorem tendsto_dual_unitSignal (f : Completion PeriodicFour →L[ℝ] ℝ) :
    Tendsto (fun k ↦ f (unitSignal k)) atTop (𝓝 0) := by
  have h := tendsto_dual_signal (f.comp Completion.toComplL)
  simpa only [unitSignal, map_smul, smul_eq_mul, mul_zero,
    ContinuousLinearMap.comp_apply, Completion.coe_toComplL]
    using h.const_mul ‖seed‖⁻¹

/-- Both signs give constant fourth powers, with a strict gap. -/
theorem exists_gap_unitSignal :
    ∃ a b : ℝ, b < a ∧
      (∀ k, ‖(const 1 : Completion PeriodicFour) + unitSignal k‖ ^ 4 = a) ∧
      (∀ k, ‖(const 1 : Completion PeriodicFour) + -unitSignal k‖ ^ 4 = b) := by
  let r := ‖seed‖⁻¹
  have hr : 0 < r := inv_pos.mpr norm_seed_pos
  let P : ℝ → ℝ := fun t ↦ 1 ^ 4 + t ^ 2 * (12 * 1 ^ 2 + 8 * 1 * t + 6 * t ^ 2)
  have h (k : ℕ) (t : ℝ) :
      ‖(const 1 : Completion PeriodicFour) + t • (signal k : Completion PeriodicFour)‖ ^ 4 =
        P t := by
    rw [← Completion.coe_smul, ← Completion.coe_add, Completion.norm_coe]
    exact norm_const_add_smul_stretch_pow (Nat.factorial_pos k) 1 t
  refine ⟨P r, P (-r), ?_, fun k ↦ h k r, fun k ↦ ?_⟩
  · unfold P
    linarith only [pow_pos hr 3]
  · rw [unitSignal, ← neg_smul]
    exact h k (-r)

end TopologyByExample.Banach.PeriodicFour
