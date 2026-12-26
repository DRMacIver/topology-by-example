/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Rosenthal
public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
import Mathlib.Tactic.Linarith

/-!
# Sign patterns for translates of coefficients

If differences of two left translates of a coefficient can display all
finite sign patterns, with a fixed gap, the orbit of its vector contains
a sequence equivalent to the unit vector basis of ℓ¹.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

variable {G E : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Uniformly bounded sign witnesses on a bounded sequence imply the ℓ¹ estimate. -/
theorem isL1Basis_of_signs {x : ℕ → E} {R C δ : ℝ} (hR : ∀ i, ‖x i‖ ≤ R)
    (hδ : 0 < δ) (h : ∀ n (t : Fin n → Bool), ∃ f : StrongDual ℝ E, ‖f‖ ≤ C ∧
      ∀ i, if t i then δ ≤ f (x i.val) else f (x i.val) ≤ -δ) : IsL1Basis x := by
  have hC : 0 < |C| + 1 := by positivity
  refine ⟨δ / (|C| + 1), |R| + 1, by positivity, by positivity, fun n a ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨f, hf, hs⟩ := h n fun i ↦ decide (0 ≤ a i)
    rw [div_mul_eq_mul_div, div_le_iff₀ hC, mul_comm _ (|C| + 1)]
    calc
      _ ≤ f (∑ i, a i • x i.val) := by
        rw [map_sum, Finset.mul_sum]
        refine Finset.sum_le_sum fun i _ ↦ ?_
        rw [map_smul, smul_eq_mul]
        by_cases hi : 0 ≤ a i
        · rw [abs_of_nonneg hi, mul_comm]
          exact mul_le_mul_of_nonneg_left (by simpa [hi] using hs i) hi
        rw [abs_of_neg (lt_of_not_ge hi), mul_neg, ← neg_mul, mul_comm]
        exact mul_le_mul_of_nonpos_left (by simpa [hi] using hs i) (le_of_not_ge hi)
      _ ≤ _ := (le_abs_self _).trans (f.le_of_opNorm_le
        (hf.trans (by linarith [le_abs_self C])) _)
  · rw [Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
    rw [norm_smul, Real.norm_eq_abs, mul_comm]
    exact mul_le_mul_of_nonneg_right ((hR _).trans (by linarith [le_abs_self R])) (abs_nonneg _)

/-- Left translates of matrix coefficients on a Rosenthal space cannot
realize all finite sign patterns by differences with a fixed gap. -/
theorem IsRosenthal.not_sign_pattern (h : IsRosenthal E) (π : StrongLinearAction G E)
    (v : E) (ψ : StrongDual ℝ E) (a : ℕ → G) {δ : ℝ} (hδ : 0 < δ) :
    ¬ ∀ n (t : Fin n → Bool), ∃ b c : G, ∀ i,
      if t i then π.coefficient v ψ (c * a i.val) + δ ≤ π.coefficient v ψ (b * a i.val)
      else π.coefficient v ψ (b * a i.val) + δ ≤ π.coefficient v ψ (c * a i.val) := by
  intro hp
  let f (g : G) := ψ.comp (π.act g).toContinuousLinearMap
  have hf (g : G) : ‖f g‖ ≤ ‖ψ‖ := by
    refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun x ↦ ?_
    simpa [f] using ψ.le_opNorm (π.act g x)
  refine h ⟨fun i ↦ π.act (a i) v, isL1Basis_of_signs (R := ‖v‖)
    (C := ‖ψ‖ + ‖ψ‖) (fun i ↦ ((π.act _).norm_map _).le) hδ ?_⟩
  intro n t
  obtain ⟨b, c, hb⟩ := hp n t
  refine ⟨f b - f c, (norm_sub_le _ _).trans (add_le_add (hf b) (hf c)), fun i ↦ ?_⟩
  have hi := hb i
  change (if t i then δ ≤ ψ (π.act b (π.act _ v)) - ψ (π.act c (π.act _ v))
    else ψ (π.act b (π.act _ v)) - ψ (π.act c (π.act _ v)) ≤ -δ)
  simp only [StrongLinearAction.coefficient, π.mul_act] at hi
  split_ifs at * <;> linarith

end TopologyByExample.Banach
