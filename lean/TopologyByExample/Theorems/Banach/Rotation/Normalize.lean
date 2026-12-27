/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Asymptote

/-!
# Normalizing nets with convergent norms

The asymptotic sum controls arbitrary weakly null nets whose norms converge.
The extension hypothesis also promotes weak convergence to norm convergence
when the limiting norm is attained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (G : Geometry E) {ι : Type*} {l : Filter ι} {u : ι → E} {x : E} {b : ℝ}

open Classical in
/-- Normalize at every nonzero vector, with a unit vector as fallback. -/
def normalize (x : E) : E := if x = 0 then G.unit else ‖x‖⁻¹ • x

theorem norm_normalize (x : E) : ‖G.normalize x‖ = 1 := by
  unfold normalize
  split
  · exact G.norm_unit
  · exact norm_smul_inv_norm (𝕜 := ℝ) ‹_›

theorem smul_normalize (x : E) : ‖x‖ • G.normalize x = x := by
  unfold normalize
  split
  · simp_all
  · exact smul_inv_smul₀ (norm_ne_zero_iff.mpr ‹_›) _

theorem weak_normalize (hw : WeakTendsto u l x) (hb : Tendsto (fun i ↦ ‖u i‖) l (𝓝 b))
    (hp : 0 < b) : WeakTendsto (fun i ↦ G.normalize (u i)) l (b⁻¹ • x) := by
  apply (hw.smul (hb.inv₀ hp.ne')).congr'
  filter_upwards [hb.eventually (lt_mem_nhds hp)] with i hi
  classical
  simp only [normalize, ite_eq_right (norm_pos_iff.mp hi)]

theorem limit_add (x : E) (hw : WeakTendsto u l 0) (hb : Tendsto (fun i ↦ ‖u i‖) l (𝓝 b))
    (hn : 0 ≤ b) : Tendsto (fun i ↦ ‖x + u i‖) l (𝓝 (G.combine ‖x‖ b)) := by
  rcases hn.eq_or_lt with he | hp
  · subst b
    rw [G.zero_right (norm_nonneg _)]
    have hl := (tendsto_zero_iff_norm_tendsto_zero.mpr hb).const_add x
    rw [add_zero] at hl
    exact hl.norm
  have hw' := G.weak_normalize hw hb hp
  rw [smul_zero] at hw'
  have h := G.limit_at x b (fun i ↦ G.norm_normalize (u i)) hw'
  have ht : Tendsto (fun i ↦ |‖u i‖ - b|) l (𝓝 0) := by
    simpa using (hb.sub_const b).abs
  have hs (i : ι) :
      |‖x + u i‖ - ‖x + b • G.normalize (u i)‖| ≤ |‖u i‖ - b| := by
    apply (abs_norm_sub_norm_le _ _).trans
    rw [add_sub_add_left_eq_sub]
    apply le_of_eq
    calc
      _ = ‖(‖u i‖ - b) • G.normalize (u i)‖ := by rw [sub_smul, G.smul_normalize]
      _ = _ := by rw [norm_smul, Real.norm_eq_abs, G.norm_normalize, mul_one]
  have h₁ := h.sub ht
  have h₂ := h.add ht
  rw [sub_zero] at h₁
  rw [add_zero] at h₂
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le h₁ h₂
    (fun i ↦ by linarith [(abs_le.mp (hs i)).1])
    (fun i ↦ by linarith [(abs_le.mp (hs i)).2])

include G in
theorem kadec (hw : WeakTendsto u l x) (hb : Tendsto (fun i ↦ ‖u i‖) l (𝓝 ‖x‖)) :
    Tendsto u l (𝓝 x) := by
  by_cases hx : x = 0
  · rw [hx, norm_zero] at hb
    rw [hx]
    exact tendsto_zero_iff_norm_tendsto_zero.mpr hb
  have hn := G.extendsNorm.kadec (G.weak_normalize hw hb (norm_pos_iff.mpr hx))
    (fun i ↦ (G.norm_normalize (u i)).trans (norm_smul_inv_norm (𝕜 := ℝ) hx).symm)
  have h := hb.smul hn
  rw [smul_inv_smul₀ (norm_ne_zero_iff.mpr hx)] at h
  exact h.congr fun i ↦ G.smul_normalize _

end TopologyByExample.Banach.Rotation.Geometry
