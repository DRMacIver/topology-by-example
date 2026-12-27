/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Normalize

/-!
# Continuity and bounds for the asymptotic sum

Homogeneity and a Lipschitz estimate pass to the limit from the original
norm. Weak lower semicontinuity bounds the sum from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable (G : Geometry E)

theorem homogeneous {r : ℝ} (hr : 0 ≤ r) (a b : ℝ) :
    G.combine (r * a) (r * b) = r * G.combine a b := by
  obtain ⟨u, hu, hw⟩ := G.net
  apply tendsto_nhds_unique (G.limit _ _ hu hw)
  apply ((G.limit a b hu hw).const_mul r).congr
  intro i
  rw [mul_smul, mul_smul, ← smul_add, norm_smul, Real.norm_of_nonneg hr]

theorem ge_left (a b : ℝ) : a ≤ G.combine a b := by
  obtain ⟨u, hu, hw⟩ := G.net
  have hw' := (WeakTendsto.const (x := a • G.unit)).add
    (hw.smul (tendsto_const_nhds (x := b)))
  rw [smul_zero, add_zero] at hw'
  obtain ⟨φ, hφ, he⟩ := exists_dual_vector'' ℝ (a • G.unit)
  have hl := le_of_tendsto_of_tendsto' (hw' φ) (G.limit a b hu hw) fun i ↦
    (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans
      ((φ.le_opNorm _).trans (mul_le_of_le_one_left (norm_nonneg _) hφ)))
  change φ (a • G.unit) = ‖a • G.unit‖ at he
  rw [he, norm_smul, G.norm_unit, mul_one, Real.norm_eq_abs] at hl
  exact (le_abs_self _).trans hl

theorem nonneg (a b : ℝ) : 0 ≤ G.combine a b := by
  obtain ⟨u, hu, hw⟩ := G.net
  exact ge_of_tendsto' (G.limit a b hu hw) (fun _ ↦ norm_nonneg _)

theorem lipschitz (a b c d : ℝ) :
    |G.combine a b - G.combine c d| ≤ |a - c| + |b - d| := by
  obtain ⟨u, hu, hw⟩ := G.net
  apply le_of_tendsto' ((G.limit a b hu hw).sub (G.limit c d hu hw)).abs
  intro i
  apply (abs_norm_sub_norm_le _ _).trans
  rw [add_sub_add_comm, ← sub_smul, ← sub_smul]
  apply (norm_add_le _ _).trans
  rw [norm_smul, norm_smul, G.norm_unit, hu, mul_one, mul_one, Real.norm_eq_abs,
    Real.norm_eq_abs]

theorem tendsto {ι : Type*} {l : Filter ι} {f g : ι → ℝ} {a b : ℝ}
    (hf : Tendsto f l (𝓝 a)) (hg : Tendsto g l (𝓝 b)) :
    Tendsto (fun i ↦ G.combine (f i) (g i)) l (𝓝 (G.combine a b)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have h : Tendsto (fun i ↦ |f i - a| + |g i - b|) l (𝓝 0) := by
    simpa using ((hf.sub_const a).abs.add (hg.sub_const b).abs)
  exact squeeze_zero (fun _ ↦ norm_nonneg _) (fun i ↦
    (Real.norm_eq_abs _).le.trans (G.lipschitz _ _ _ _)) h

theorem one_lt : 1 < G.combine 1 1 := by
  refine (G.ge_left 1 1).lt_of_ne ?_
  intro he
  obtain ⟨u, hu, hw⟩ := G.net
  have hl := G.limit_at G.unit 1 hu hw
  rw [G.norm_unit, ← he] at hl
  simp only [one_smul] at hl
  have hln : Tendsto (fun i ↦ ‖G.unit + u i‖) atTop (𝓝 ‖G.unit‖) := by
    rw [G.norm_unit]
    exact hl
  have hw' := (WeakTendsto.const (x := G.unit)).add hw
  rw [add_zero] at hw'
  have h := (G.kadec hw' hln).sub_const G.unit
  rw [sub_self] at h
  have hz : Tendsto (fun _ : Finset (StrongDual ℝ E) ↦ (1 : ℝ)) atTop (𝓝 0) := by
    simpa only [add_sub_cancel_left, hu, norm_zero] using h.norm
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hz)

end TopologyByExample.Banach.Rotation.Geometry
