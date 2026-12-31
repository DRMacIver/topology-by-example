/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Tactic.Linarith

/-!
# Relative error of displacements in overlapping charts

Strict differentiability in both directions bounds the error of linearisation
relative to the displacement in the reference chart. The two endpoints may vary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Asymptotics

namespace TopologyByExample.FixedPointIndex

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Strict coordinate changes can be linearised on all pairs of points in a neighbourhood. -/
theorem secant_bound (e r : OpenPartialHomeomorph X E)
    {x : X} (he : x ∈ e.source) (hr : x ∈ r.source)
    {A B : E →L[ℝ] E} (ha : HasStrictFDerivAt (r ∘ e.symm) A (e x))
    (hb : HasStrictFDerivAt (e ∘ r.symm) B (r x)) :
    ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U,
      ‖r z - r y - A (e z - e y)‖ ≤ ‖r z - r y‖ / 8 := by
  have hc (i : OpenPartialHomeomorph X E) (hi : x ∈ i.source) :
      Tendsto (fun p : X × X ↦ (i p.1, i p.2)) (𝓝 (x, x)) (𝓝 (i x, i x)) :=
    (((i.continuousAt hi).comp continuousAt_fst).prodMk
      ((i.continuousAt hi).comp continuousAt_snd)).tendsto
  have h₁ : (fun p : X × X ↦ r p.1 - r p.2 - A (e p.1 - e p.2)) =o[𝓝 (x, x)]
      (fun p ↦ e p.1 - e p.2) := by
    refine (ha.isLittleO.comp_tendsto (hc e he)).congr' ?_ .rfl
    filter_upwards [prod_mem_nhds (e.open_source.mem_nhds he) (e.open_source.mem_nhds he)]
      with p hp
    simp only [Function.comp_apply, e.left_inv hp.1, e.left_inv hp.2]
  have h₂ : (fun p : X × X ↦ e p.1 - e p.2) =O[𝓝 (x, x)]
      (fun p ↦ r p.1 - r p.2) := by
    refine (hb.isBigO_sub.comp_tendsto (hc r hr)).congr' ?_ .rfl
    filter_upwards [prod_mem_nhds (r.open_source.mem_nhds hr) (r.open_source.mem_nhds hr)]
      with p hp
    simp only [Function.comp_apply, r.left_inv hp.1, r.left_inv hp.2]
  obtain ⟨U, hU, V, hV, h⟩ := mem_nhds_prod_iff.mp
    (isLittleO_iff.mp (h₁.trans_isBigO h₂) (show (0 : ℝ) < 1 / 8 by norm_num))
  refine ⟨U ∩ V, inter_mem hU hV, fun y hy z hz ↦ ?_⟩
  simpa only [mem_ofPred_eq, div_eq_inv_mul, mul_one] using
    h (show (z, y) ∈ U ×ˢ V from ⟨hz.1, hy.2⟩)

/-- A direction that agrees well with the tested displacement gives a strict increase. -/
theorem secant_increase (L : E →L[ℝ] ℝ) (hl : ‖L‖ = 1)
    (w d q : E) (hw : ‖w‖ / 2 < L w) {a : ℝ} (ha : 0 < a)
    (hq : ‖w - q‖ ≤ ‖w‖ / 8) (hd : ‖d - a • q‖ ≤ ‖d‖ / 8) : 0 < L d := by
  have h₁ : ‖q‖ ≤ ‖w‖ + ‖w‖ / 8 := by
    exact (norm_le_norm_add_norm_sub w q).trans (add_le_add_right hq _)
  have h₂ : ‖d‖ ≤ a * ‖q‖ + ‖d‖ / 8 := by
    have h := norm_le_norm_add_norm_sub (a • q) d
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos ha, norm_sub_rev] at h
    linarith only [h, hd]
  have h₃ (y : E) : L y ≤ ‖y‖ := by
    have h := L.le_opNorm y
    rw [hl, one_mul, Real.norm_eq_abs] at h
    exact (le_abs_self _).trans h
  have h₄ := (h₃ (w - q)).trans hq
  rw [map_sub] at h₄
  rw [norm_sub_rev] at hd
  have h₅ := (h₃ (a • q - d)).trans hd
  rw [map_sub, map_smul, smul_eq_mul] at h₅
  linarith only [h₂, h₅, mul_le_mul_of_nonneg_left h₁ ha.le,
    mul_lt_mul_of_pos_left hw ha, mul_le_mul_of_nonneg_left h₄ ha.le,
    mul_nonneg ha.le (norm_nonneg w)]

end TopologyByExample.FixedPointIndex
