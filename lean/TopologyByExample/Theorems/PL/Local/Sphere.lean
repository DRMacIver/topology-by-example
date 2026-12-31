/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Local.Radial
public import TopologyByExample.Theorems.PL.Local.Transport
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.TypeStar

/-!
# The unit sphere as a local link

The local link at any point of a space modeled on a real normed space has the homotopy
type of the unit sphere. The zero-dimensional case gives an empty local link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open ContinuousMap Filter Topology unitInterval

namespace IsLocalLink

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The norm and normalization map give radial coordinates near the origin. -/
theorem sphere_zero (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :
    IsLocalLink (0 : E) (Metric.sphere (0 : E) 1) := by
  let A := Puncture (0 : E) {y | ‖y‖ < 1}
  let d : C(A, Metric.sphere (0 : E) 1) :=
    ⟨fun z ↦ ⟨‖z.val‖⁻¹ • z.val, by
      rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg _))]
      exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr z.property.2)⟩,
      by
        apply Continuous.subtype_mk
        exact (continuous_subtypeVal.norm.inv₀ (fun z : A ↦ norm_ne_zero_iff.mpr z.property.2)).smul
          continuous_subtypeVal⟩
  let ray : C(I × Metric.sphere (0 : E) 1, E) :=
    ⟨fun p ↦ p.1.val • p.2.val, (continuous_subtypeVal.comp continuous_fst).smul
      (continuous_subtypeVal.comp continuous_snd)⟩
  have hrad (t : I) (b : Metric.sphere (0 : E) 1) : ‖ray (t, b)‖ = t.val := by
    change ‖t.val • b.val‖ = _
    rw [norm_smul, Real.norm_of_nonneg t.property.1, norm_eq_of_mem_sphere b, mul_one]
  refine of_radial norm continuous_norm norm_zero (fun _ h ↦ norm_pos_iff.mpr h)
    ?_ d ray hrad ?_ ?_
  · intro O hO
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hO
    exact ⟨ε, hε, fun _ hy ↦ hsub (mem_ball_zero_iff.mpr hy)⟩
  · intro z t b hz
    have hnorm : ‖z.val‖ = t.val := by rw [hz, hrad]
    apply Subtype.ext
    change ‖z.val‖⁻¹ • z.val = b.val
    rw [hnorm, hz]
    exact inv_smul_smul₀ (hnorm ▸ norm_ne_zero_iff.mpr z.property.2) _
  · intro z
    exact smul_inv_smul₀ (norm_ne_zero_iff.mpr z.property.2) _

/-- In a real normed space the unit sphere is a local link at every point. -/
theorem sphere (x : E) : IsLocalLink x (Metric.sphere (0 : E) 1) := by
  apply comap (Homeomorph.subRight x).toOpenPartialHomeomorph _ (Set.mem_univ _)
  change IsLocalLink (x - x) _
  rw [sub_self]
  exact sphere_zero E

end IsLocalLink

end TopologyByExample.PL
