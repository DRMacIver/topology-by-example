/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HairyBall.Polynomial
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Polynomial integration of absolute determinants near the identity

For a continuous family of linear operators on a compact space,
the determinant of the identity plus a small multiple of the
operator is uniformly positive. Integrating its absolute value
gives a polynomial near zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Polynomial MeasureTheory Module

namespace TopologyByExample.Banach

variable {T E : Type*} [TopologicalSpace T] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [FiniteDimensional ℝ E] {A : Set T} {F : T → E →L[ℝ] E}

/-- The determinant of the identity plus a scalar multiple of a
continuous family is polynomial in the scalar. -/
theorem polynomialFamily_det_one_add (hF : ContinuousOn F A) :
    PolynomialFamily A (fun x t ↦ (ContinuousLinearMap.id ℝ E + t • F x).det) := by
  let b := finBasis ℝ E
  let M (x : T) := LinearMap.toMatrix b b (F x).toLinearMap
  have hm (i j) : ContinuousOn (fun x ↦ M x i j) A := by
    have hc := (ContinuousLinearMap.apply ℝ E (b j)).continuous.comp_continuousOn hF
    apply ((b.coord i).continuous_of_finiteDimensional.comp_continuousOn hc).congr
    intro x _
    simp [M, LinearMap.toMatrix_apply]
  have he (x : T) (t : ℝ) : (ContinuousLinearMap.id ℝ E + t • F x).det =
      (1 + t • M x).det := by
    rw [ContinuousLinearMap.det, ← LinearMap.det_toMatrix b]
    simp only [ContinuousLinearMap.toLinearMap_add, ContinuousLinearMap.coe_id,
      ContinuousLinearMap.toLinearMap_smul, map_add, LinearMap.toMatrix_id_eq_basis_toMatrix,
      Basis.toMatrix_self, map_smul, M]
  simp_rw [he]
  apply PolynomialFamily.det
  intro i j
  let r := (1 : Matrix (Fin (finrank ℝ E)) (Fin (finrank ℝ E)) ℝ) i j
  simpa only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, eval_X, mul_comm, r]
    using (PolynomialFamily.const A r).add (PolynomialFamily.term (hm i j) X)

omit [FiniteDimensional ℝ E] in
/-- Positivity of the determinant near the identity, uniformly on
a compact parameter set. -/
theorem eventually_pos_det_one_add (hF : ContinuousOn F A) (ha : IsCompact A) :
    ∀ᶠ t : ℝ in 𝓝 0, ∀ x ∈ A, 0 < (ContinuousLinearMap.id ℝ E + t • F x).det := by
  let D (p : ℝ × A) := (ContinuousLinearMap.id ℝ E + p.1 • F p.2.val).det
  have hd : Continuous D := ContinuousLinearMap.continuous_det.comp
    (continuous_const.add (continuous_fst.smul (hF.domRestrict.comp continuous_snd)))
  have hs : {(0 : ℝ)} ×ˢ (univ : Set A) ⊆ {p | 0 < D p} := by
    rintro ⟨_, x⟩ ⟨(rfl : _ = (0 : ℝ)), _⟩
    simp [D, ContinuousLinearMap.det]
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha
  obtain ⟨U, V, ho, _, hu, hv, hs'⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ (isOpen_lt continuous_const hd) hs
  filter_upwards [ho.mem_nhds (hu (mem_singleton _))] with t ht x hx
  exact hs' (show (t, ⟨x, hx⟩) ∈ U ×ˢ V from ⟨ht, hv (mem_univ _)⟩)

/-- The integrated absolute determinant is polynomial near time zero. -/
theorem exists_polynomial_integral_abs_det [MeasurableSpace T] [BorelSpace T] [T2Space T]
    (hF : ContinuousOn F A) (ha : IsCompact A) (μ : Measure T) [IsFiniteMeasureOnCompacts μ] :
    ∃ p : ℝ[X], ∀ᶠ t : ℝ in 𝓝 0,
      (∫ x in A, |(ContinuousLinearMap.id ℝ E + t • F x).det| ∂μ) = p.eval t := by
  obtain ⟨p, hp⟩ := (polynomialFamily_det_one_add hF).integral ha μ
  refine ⟨p, ?_⟩
  filter_upwards [eventually_pos_det_one_add hF ha] with t ht
  exact (setIntegral_congr_fun ha.measurableSet
    (fun x hx ↦ abs_of_pos (ht x hx))).trans (hp t)

end TopologyByExample.Banach
