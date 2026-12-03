/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentPlacement

/-!
# Boundary and central-line control in the placed attachment

Native strip-coordinate limits imply the boundary identity required by the
ambient extension. The incoming central line then converges to the newly
inserted origin in the completed topology. These statements retain the given
strip chart throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- Native longitude and height limits give the ambient boundary identity directly. -/
theorem chartSlit_boundaryIdentity_of_limits (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c)
    (hboundary : ∀ x ∉ U, ∃ a : ℝ, 0 < c a ∧
      Tendsto (fun p : U ↦ (e p).1) (comap Subtype.val (𝓝 x)) (𝓝 a) ∧
      Tendsto (fun p : U ↦ (e p).2) (comap Subtype.val (𝓝 x)) atTop) :
    RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c) := by
  intro x hx
  obtain ⟨a, ha, hlongitude, hheight⟩ := hboundary x hx
  obtain ⟨V, hV, haV, R, _, hfixed⟩ := exists_fixed_upper_strip c hcont ha
  have hevent : ∀ᶠ p : U in comap Subtype.val (𝓝 x), chartSlit e c p = p := by
    filter_upwards [hlongitude.eventually (hV.mem_nhds haV),
      hheight.eventually (eventually_ge_atTop R)] with p hpV hpR
    apply e.injective
    simpa only [chartSlit, Homeomorph.apply_symm_apply, Prod.mk.eta] using
      hfixed (e p).1 hpV (e p).2 hpR
  obtain ⟨W, hW, hsub⟩ := mem_comap.mp hevent
  exact ⟨W, hW, fun p hp ↦ congrArg Subtype.val (hsub hp)⟩

/-- The incoming central line in the native chart converges to the start of the omitted ray. -/
theorem relativeMap_central_tendsto (c : ℝ → ℝ) (hc : c 0 = 0) :
    Tendsto (fun y : ℝ ↦ relativeMap c (0, y)) atTop (𝓝 ((0, 1) : ℝ × ℝ)) := by
  simpa only [relativeMap, hc] using
    (tendsto_const_nhds (x := (0 : ℝ))).prodMk_nhds tendsto_relativeHeight_central

/-- Approaching the omitted ray through old images forces native coordinates to approach
the central end: longitude tends to the zero and height tends to infinity. -/
theorem relativeMap_missing_end (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) {x v : ℝ} (hx : c x = 0) (hv : 1 ≤ v) :
    Tendsto (Prod.fst : ℝ × ℝ → ℝ) (comap (relativeMap c) (𝓝 (x, v))) (𝓝 x) ∧
      Tendsto (Prod.snd : ℝ × ℝ → ℝ) (comap (relativeMap c) (𝓝 (x, v))) atTop := by
  let l := comap (relativeMap c) (𝓝 (x, v))
  have hq : Tendsto (fun p ↦ (relativeHomeomorph c hcont hc p : ℝ × ℝ)) l (𝓝 (x, v)) :=
    tendsto_comap
  constructor
  · simpa only [relativeHomeomorph_apply, relativeMap] using hq.fst_nhds
  · simpa only [Homeomorph.symm_apply_apply] using tendsto_inverse_height c hcont hc hx hv hq

/-- The retained central line really converges to the new fibre origin in the completed
space, with no change of its prescribed longitudinal coordinate. -/
theorem placed_central_tendsto (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    Tendsto (fun y : ℝ ↦ (placedData hU e c hcont hc hzero hfix).old (e.symm (0, y)))
      atTop (𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)) := by
  apply SlitCompletion.Data.tendsto_old
  change Tendsto (fun y : ℝ ↦ RelativeOpenEmbedding.extend (chartSlit e c)
    (e.symm (0, y))) atTop (𝓝 (chartRay e fibreZero : Y))
  simp_rw [RelativeOpenEmbedding.extend_apply_mem, chartSlit, Homeomorph.apply_symm_apply,
    chartRay, verticalRay_zero]
  exact (continuous_subtypeVal.comp e.symm.continuous).continuousAt.tendsto.comp
    (relativeMap_central_tendsto c ((hzero 0).mpr rfl))

end TopologyByExample.PrueferAttachment
