/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp0478

/-!
# Resolution of `TBE-OP-0460`

Refutes `ArhangelskiiUniversalSeparableMetricGroupDimN` (OPIT II, Ch. 41, Question 7, `τ = ω`,
non-abelian) at `n = 1` in ZFC: any Hausdorff topological group `G` admitting topological group
embeddings of both `Multiplicative ℝ` and `Circle` contains a closed copy of the square `[0, 1]²`
via `(s, t) ↦ φ (ofAdd s) * ψ (exp (π t))` (no commutativity of `G` is required), contradicting
`CoveringDimLe 1 G` via Brouwer's dimension theorem (`TbeOp0478`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0460

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square_nonabelian {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ ((Multiplicative.ofAdd (y 0 : ℝ))⁻¹ * Multiplicative.ofAdd (x 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) * (Circle.exp (π * (x 1 : ℝ)))⁻¹) := by
    dsimp only [f] at hxy
    rw [map_mul, map_inv, map_mul, map_inv]
    calc (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ * φ (Multiplicative.ofAdd (x 0 : ℝ))
        = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
      _ = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (y 0 : ℝ)) * ψ (Circle.exp (π * (y 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by rw [hxy]
      _ = ψ (Circle.exp (π * (y 1 : ℝ))) * (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  have h0_eq : Multiplicative.ofAdd (x 0 : ℝ) = Multiplicative.ofAdd (y 0 : ℝ) :=
    (inv_mul_eq_one.1 h0).symm
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0_eq)
  rw [h0, map_one, eq_comm, map_mul, map_inv, mul_inv_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- Refutation of `TBE-OP-0460`: there is no universal 1-dimensional separable metrizable
Hausdorff topological group. -/
theorem not_arhangelskiiUniversalSeparableMetricGroupDimN :
    ¬ Opit2Ch38To55.ArhangelskiiUniversalSeparableMetricGroupDimN := by
  intro h
  obtain ⟨H, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0460
