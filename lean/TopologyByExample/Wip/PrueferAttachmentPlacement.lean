/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PrueferAttachmentRay
public import TopologyByExample.Wip.GoodManifoldSlitCompletion

/-!
# Completing a localized slit in a retained strip chart

The relative slit map is conjugated by the specified strip chart and extended
by the identity. Its omitted ray supplies the new half-open fibre. The resulting
topology is placed on the exact sum carrier, and a fixed standard insertion
chart is retained around the new fibre for subsequent attachments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- The explicit slit map in the retained strip chart. -/
def chartSlit (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ) (p : U) : U :=
  e.symm (relativeMap c (e p))

/-- The omitted vertical fibre in the same chart. -/
def chartRay (e : U ≃ₜ ℝ × ℝ) (t : Fibre) : U := e.symm (verticalRay t)

/-- The old part is embedded openly in its specified chart. -/
theorem isOpenEmbedding_chartSlit (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) : IsOpenEmbedding (chartSlit e c) :=
  e.symm.isOpenEmbedding.comp ((isOpenEmbedding_relativeMap c hcont hc).comp e.isOpenEmbedding)

/-- The new fibre is embedded in the strip chart. -/
theorem isEmbedding_chartRay (e : U ≃ₜ ℝ × ℝ) : IsEmbedding (chartRay e) :=
  e.symm.isEmbedding.comp isClosedEmbedding_verticalRay.isEmbedding

/-- The inserted fibre is the exact complement of the old image inside the chart. -/
theorem chartRay_complementary (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0) :
    range (chartRay e) = (range (chartSlit e c))ᶜ := by
  have hRay : range (chartRay e) = e ⁻¹' range verticalRay := by
    ext p
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t, (e.apply_symm_apply _).symm⟩
    · rintro ⟨t, ht⟩
      exact ⟨t, e.injective (by simpa [chartRay] using ht)⟩
  have hOld : range (chartSlit e c) = e ⁻¹' range (relativeMap c) := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      exact ⟨e q, (e.apply_symm_apply _).symm⟩
    · rintro ⟨q, hq⟩
      exact ⟨e.symm q, e.injective (by simpa [chartSlit] using hq)⟩
  rw [hRay, hOld, verticalRay_complementary c hc hzero, preimage_compl]

/-- A fully explicit relative slit gives a completed topology on `Y ⊕ Fibre`.
The boundary identity is the local support condition used only to extend the chart map. -/
def placedData (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    SlitCompletion.Data Y Fibre :=
  SlitCompletion.ofRelative hU (isOpenEmbedding_chartSlit e c hcont hc) hfix
    (isEmbedding_chartRay e) (chartRay_complementary e c hc hzero)

variable (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
  (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
  (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))

/-- The explicit standard insertion chart retained around the new fibre. -/
def placedFibreChart : Attached planeSlit → (placedData hU e c hcont hc hzero hfix).Space :=
  fun p ↦ (placedData hU e c hcont hc hzero hfix).coordinate.symm
    (e.symm (verticalRayChart p))

/-- The retained new-fibre chart is an open embedding into the completed stage. -/
theorem isOpenEmbedding_placedFibreChart :
    IsOpenEmbedding (placedFibreChart hU e c hcont hc hzero hfix) :=
  (placedData hU e c hcont hc hzero hfix).coordinate.symm.isOpenEmbedding.comp
    (hU.isOpenEmbedding_subtypeVal.comp
      (e.symm.isOpenEmbedding.comp verticalRayChart.isOpenEmbedding))

/-- The retained chart uses exactly the prescribed half-open fibre parameter. -/
@[simp] theorem placedFibreChart_fibre (t : Fibre) :
    placedFibreChart hU e c hcont hc hzero hfix (fibre planeSlit t) =
      (placedData hU e c hcont hc hzero hfix).fibre t := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedFibreChart, Homeomorph.apply_symm_apply, verticalRayChart_fibre,
    SlitCompletion.Data.coordinate_fibre]
  rfl

end TopologyByExample.PrueferAttachment
