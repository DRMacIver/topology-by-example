/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Averages

/-!
# Strict contractions controlling all orbit rays

The factor n/(n+4) tends to one. There remains enough slack after
scaling the sum of projections to couple the estimate with movement
in a metric group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.Unitary

universe u v w z

variable {D : Type u} [Group D] {S : Subgroup D}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {π : D →* E ≃ₗᵢ[ℂ] E} {v : E}

/-- The chosen contraction factors. -/
def factor (n : ℕ) : ℝ := (n : ℝ) / (n + 4)

theorem factor_nonneg (n : ℕ) : 0 ≤ factor n := by unfold factor; positivity

theorem factor_lt (n : ℕ) : factor n < 1 := by
  unfold factor
  exact (div_lt_one (by positivity)).mpr (by linarith)

theorem factor_margin (n : ℕ) : 1 - factor n = 4 / (n + 4) := by
  rw [factor, one_sub_div (by positivity)]
  congr 1
  ring

theorem tendsto_factor : Tendsto factor atTop (𝓝 1) := by
  have ht : Tendsto (fun n : ℕ ↦ (n : ℝ) + 4) atTop atTop :=
    tendsto_atTop_mono (f := fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ le_add_of_nonneg_right (by norm_num))
      tendsto_natCast_atTop_atTop
  have h := (tendsto_const_nhds (x := (1 : ℝ))).sub (ht.const_div_atTop 4)
  rw [sub_zero] at h
  exact h.congr fun n ↦ by rw [← factor_margin, sub_sub_cancel]

/-- A strict finite-rank test with prescribed eigenvectors and a uniform
error at every other orbit vector. -/
theorem exists_ray_test (h : Vanishes S π v) (hv : ‖v‖ = 1)
    (s : Finset D) (hs : (s : Set D) ⊆ S) (n : ℕ) :
    ∃ T : FiniteTest S π v,
      (∀ x, ‖T.op x‖ ≤ factor n * ‖x‖) ∧
      (∀ g ∈ s, T.op (π g v) = factor n • π g v) ∧
      ∀ g ∈ S, ∃ r ∈ Icc (0 : ℝ) (factor n),
        ‖T.op (π g v) - r • π g v‖ ≤ (1 - factor n) / 2 := by
  obtain ⟨T, ht, he, hr⟩ := exists_sum_test h hv s hs n
  let a := ((n : ℝ) + 4)⁻¹
  have ha : 0 ≤ a := by unfold a; positivity
  have eq : factor n = a * n := by rw [factor, div_eq_inv_mul]
  refine ⟨T.scale a, ?_, ?_, ?_⟩
  · intro x
    rw [FiniteTest.scale_apply, norm_smul, Real.norm_of_nonneg ha, eq, mul_assoc]
    exact mul_le_mul_of_nonneg_left (ht x) ha
  · intro g hg
    rw [FiniteTest.scale_apply, he g hg, eq, mul_smul]
  intro g hg
  obtain ⟨r, ⟨h₀, h₁⟩, h₂⟩ := hr g hg
  refine ⟨a * r, ⟨mul_nonneg ha h₀, eq.symm ▸ mul_le_mul_of_nonneg_left h₁ ha⟩, ?_⟩
  rw [FiniteTest.scale_apply, mul_smul, ← smul_sub, norm_smul, Real.norm_of_nonneg ha,
    factor_margin]
  apply (mul_le_mul_of_nonneg_left h₂ ha).trans_eq
  dsimp [a]
  ring

end TopologyByExample.Banach.Unitary
