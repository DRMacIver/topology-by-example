/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcArcLike
public import TopologyByExample.Spaces.PseudoArcProperties
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Operator.NNNorm

/-!
# Prescribing the two endpoints of the plane construction

An affine complex similarity, expressed in real plane coordinates, transports
our normalized chain sequence to any two distinct prescribed plane points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.PseudoArcConstruction

/-- The complex affine map taking zero to `a` and one to `b`. -/
def complexEndpointChart (a b : ℂ) (hab : a ≠ b) : ℂ ≃ₜ ℂ where
  toFun z := (b - a) * z + a
  invFun z := (z - a) / (b - a)
  left_inv z := by field_simp [sub_ne_zero.mpr hab.symm]; ring
  right_inv z := by field_simp [sub_ne_zero.mpr hab.symm]; ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The affine endpoint chart has a global Lipschitz bound. -/
theorem lipschitz_complexEndpointChart (a b : ℂ) (hab : a ≠ b) :
    LipschitzWith ‖b - a‖₊ (complexEndpointChart a b hab) := by
  apply LipschitzWith.of_dist_le_mul
  intro z w
  change dist ((b - a) * z + a) ((b - a) * w + a) ≤ _
  rw [dist_add_right, dist_eq_norm, ← mul_sub, norm_mul, dist_eq_norm]
  rfl

/-- A Lipschitz plane homeomorphism can prescribe the two normalized endpoints. -/
theorem exists_endpoint_chart (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ (h : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (K : ℝ≥0),
      0 < K ∧ LipschitzWith K h ∧ h (0, 0) = p ∧ h (1, 0) = q := by
  let D := Complex.equivRealProdCLM
  let a := D.symm p
  let b := D.symm q
  have hab : a ≠ b := fun he ↦ hpq (D.symm.injective he)
  let g := complexEndpointChart a b hab
  let h := D.symm.toHomeomorph.trans (g.trans D.toHomeomorph)
  have hg := lipschitz_complexEndpointChart a b hab
  have hh := D.lipschitzWith.comp (hg.comp D.symm.lipschitzWith)
  refine ⟨h, ‖(D : ℂ →L[ℝ] ℝ × ℝ)‖₊ *
    (‖b - a‖₊ * ‖(D.symm : (ℝ × ℝ) →L[ℝ] ℂ)‖₊) + 1,
    by positivity, hh.weaken (by simp), ?_, ?_⟩
  · change D (g (D.symm (0, 0))) = p
    simp [D, g, complexEndpointChart, a]
  · change D (g (D.symm (1, 0))) = q
    simp [D, g, complexEndpointChart, a, b, Complex.equivRealProdCLM_symm_apply]

/-- The constructed sequence can retain any two distinct prescribed plane points. -/
theorem exists_sequence_with_endpoints (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ C : ℕ → OpenChain (ℝ × ℝ),
      (∀ n, (C (n + 1)).ClosureRefines (C n)) ∧
      (∀ ε > 0, ∃ n, (C n).MetricCrooked ε) ∧
      p ∈ limitSet C ∧ q ∈ limitSet C := by
  obtain ⟨h, K, hK, hlip, hp, hq⟩ := exists_endpoint_chart p q hpq
  refine ⟨fun n ↦ (stage n).chain.map h, ?_, ?_, ?_, ?_⟩
  · intro n
    exact (stage_closureRefines n).map h
  · intro ε hε
    have hK' : (0 : ℝ) < K := hK
    obtain ⟨n, hn⟩ := exists_metricCrooked (div_pos hε hK')
    refine ⟨n, ?_⟩
    simpa only [mul_div_cancel₀ _ hK'.ne'] using hn.map h hK hlip
  · apply mem_limitSet
    intro n
    rw [OpenChain.support_map]
    exact ⟨(0, 0), (stage n).zero_mem, hp⟩
  · apply mem_limitSet
    intro n
    rw [OpenChain.support_map]
    exact ⟨(1, 0), (stage n).one_mem, hq⟩

/-- A nondegenerate chainable continuum with nested subcontinua contains any prescribed pair. -/
theorem exists_continuum_with_endpoints (p q : ℝ × ℝ) (hpq : p ≠ q) :
    ∃ K : Set (ℝ × ℝ), IsCompact K ∧ IsConnected K ∧ p ∈ K ∧ q ∈ K ∧
      HasNestedSubcontinua K ∧
      ∀ ε > 0, ∃ C : OpenChain (ℝ × ℝ), K ⊆ C.support ∧ C.HasMesh ε := by
  obtain ⟨h, L, hL, hlip, hp, hq⟩ := exists_endpoint_chart p q hpq
  refine ⟨h '' carrier, isCompact_carrier.image h.continuous,
    isConnected_carrier.image h h.continuous.continuousOn,
    ⟨(0, 0), zero_mem_carrier, hp⟩, ⟨(1, 0), one_mem_carrier, hq⟩, ?_, ?_⟩
  · exact hasNestedSubcontinua.of_injective (h.image carrier).symm.continuous
      (h.image carrier).symm.injective
  · intro ε hε
    have hL' : (0 : ℝ) < L := hL
    obtain ⟨C, hcover, hmesh⟩ := chainable (ε / L) (div_pos hε hL')
    refine ⟨C.map h, ?_, ?_⟩
    · rw [OpenChain.support_map]
      exact image_mono hcover
    · simpa only [mul_div_cancel₀ _ hL'.ne'] using hmesh.map h hL hlip

end TopologyByExample.PseudoArcConstruction
