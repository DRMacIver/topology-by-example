/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentPlacementControl
public import TopologyByExample.Theorems.SlitCompletionContinuity

/-!
# Extending the blowdown over the new fibre

If the old blowdown tends to a single boundary value at the central native end,
then its extension constant on the entire newly inserted fibre is continuous.
The inverse-height estimate supplies the limit at every point of that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {U : Set Y}

/-- Native end control transfers to every old-point filter approaching a point of the new
ray in the ambient slit coordinates. -/
theorem placed_old_blowdown_limit (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) (b : Y → Z) (z : Z)
    (hend : Tendsto (fun p : ℝ × ℝ ↦ b (e.symm p)) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 z))
    (t : Fibre) :
    Tendsto b (comap (RelativeOpenEmbedding.extend (chartSlit e c))
      (𝓝 (chartRay e t : Y))) (𝓝 z) := by
  let l := comap (RelativeOpenEmbedding.extend (chartSlit e c)) (𝓝 (chartRay e t : Y))
  have hmap : Tendsto (RelativeOpenEmbedding.extend (chartSlit e c)) l
      (𝓝 (chartRay e t : Y)) := tendsto_comap
  have hUmem : U ∈ l := by
    have := hmap.eventually (hU.mem_nhds (chartRay e t).property)
    filter_upwards [this] with y hy
    exact (RelativeOpenEmbedding.extend_mem_iff (chartSlit e c) y).mp hy
  have hrange : range (Subtype.val : U → Y) ∈ l := by simpa only [Subtype.range_coe] using hUmem
  change Tendsto b l (𝓝 z)
  rw [← map_comap_of_mem hrange, tendsto_map'_iff]
  let l' := comap (Subtype.val : U → Y) l
  have hsub : Tendsto (Subtype.val : U → Y) l' l := tendsto_comap
  have hchart : Tendsto (chartSlit e c) l' (𝓝 (chartRay e t)) := by
    apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
    simpa only [Function.comp_def, RelativeOpenEmbedding.extend_apply_mem] using hmap.comp hsub
  have hnative : Tendsto (relativeMap c ∘ e) l' (𝓝 (verticalRay t)) := by
    have := e.continuous.continuousAt.tendsto.comp hchart
    simpa only [chartSlit, chartRay, Function.comp_def, Homeomorph.apply_symm_apply] using this
  have he : Tendsto e l' (comap (relativeMap c) (𝓝 (verticalRay t))) :=
    tendsto_comap_iff.mpr hnative
  have hmissing := relativeMap_missing_end c hcont hc ((hzero 0).mpr rfl)
    (show 1 ≤ (verticalRay t).2 from le_add_of_nonneg_right (fibreHalfLine t).property)
  have heend : Tendsto e l' ((𝓝 (0 : ℝ)) ×ˢ atTop) := by
    exact (hmissing.1.comp he).prodMk (hmissing.2.comp he)
  simpa only [Function.comp_def, Homeomorph.symm_apply_apply] using hend.comp heend

/-- The old blowdown extends continuously by the same boundary value on the whole new fibre. -/
theorem continuous_placed_blowdown (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))
    (b : Y → Z) (z : Z) (hb : Continuous b)
    (hend : Tendsto (fun p : ℝ × ℝ ↦ b (e.symm p)) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 z)) :
    Continuous (show (placedData hU e c hcont hc hzero hfix).Space → Z from
      Sum.elim b (fun _ ↦ z)) := by
  apply SlitCompletion.Data.continuous_sumElim _ b (fun _ ↦ z) hb continuous_const
  intro t
  exact placed_old_blowdown_limit hU e c hcont hc hzero b z hend t

end TopologyByExample.PrueferAttachment
