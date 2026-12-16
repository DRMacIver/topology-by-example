/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferPart01
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import TopologyByExample.Theorems.BrownMonotoneEngulfing
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004

/-!
# `TopologyByExample.Theorems.PrueferPart02`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SlitCompletionContinuity
section _Consolidated_001

/-!
# Continuity across the inserted fibre

A map on the completed sum carrier is continuous if its old and fibre maps are
continuous and the old map has the prescribed limits at every newly inserted
point. The boundary limits are stated entirely in ambient slit coordinates,
so explicit inverse-height estimates can supply them for the blowdown map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SlitCompletion.Data

variable {Y : Type*} {T : Type*} {Z : Type*}
  [TopologicalSpace Y] [TopologicalSpace T] [TopologicalSpace Z] (D : Data Y T)

/-- The filter on old points approaching a new fibre point is exactly the coordinate
inverse-image filter of its ambient neighbourhoods. -/
theorem comap_old_nhds_fibre (t : T) :
    comap D.old (𝓝 (D.fibre t)) = comap D.oldMap (𝓝 (D.fibreMap t)) := by
  rw [D.coordinate.isInducing.nhds_eq_comap, comap_comap]
  rfl

/-- Continuous maps on the two pieces glue when their specified boundary limits agree. -/
theorem continuous_sumElim (bOld : Y → Z) (bFibre : T → Z)
    (hOld : Continuous bOld) (hFibre : Continuous bFibre)
    (hlimit : ∀ t : T,
      Tendsto bOld (comap D.oldMap (𝓝 (D.fibreMap t))) (𝓝 (bFibre t))) :
    Continuous (show D.Space → Z from Sum.elim bOld bFibre) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  cases p with
  | inl y =>
    exact D.isOpenEmbedding_old.continuousAt_iff.mp hOld.continuousAt
  | inr t =>
    have ho : Tendsto bOld (comap D.old (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [D.comap_old_nhds_fibre]
      exact hlimit t
    have hf : Tendsto bFibre (comap D.fibre (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [← D.isClosedEmbedding_fibre.isInducing.nhds_eq_comap]
      exact hFibre.continuousAt
    exact (map_sumElim_eq (show Filter D.Space from 𝓝 (D.fibre t)) bOld bFibre).trans_le
      (sup_le ho hf)

end TopologyByExample.SlitCompletion.Data

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PrueferPart02
section _Consolidated_002

/-!
# Prüfer attachment and corridor theorems (part 2)

Consolidated module combining the following components:
- `PrueferAttachmentPlacement`: Completing a localized slit in a retained strip chart
- `PrueferAttachmentPlacementControl`: Boundary and central-line control in the placed
  attachment
- `PrueferAttachmentBlowdown`: Extending the blowdown over the new fibre
- `PrueferAttachmentPlacedTail`: Compact fibre tails in the completed topology
- `PrueferAttachmentOrigins`: Closed origins and density in the completed attachment
- `PrueferCorridorCoefficient`: A flat coefficient on escaping longitude bands
- `PrueferCorridorGate`: Strip gates on compact fibre envelopes
- `PrueferCorridorMotion`: Moving compact fibre envelopes into the strip
- `PrueferCorridorDisjoint`: Simultaneous motions in disjoint locally finite supports
- `PrueferCorridorEndControl`: Supported motions preserve a missing end
- `PrueferCorridorPlane`: Joining locally finite fibre envelopes through the strip

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Completing a localized slit in a retained strip chart -/

noncomputable section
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
end

/-! ## Boundary and central-line control in the placed attachment -/

noncomputable section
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
end

/-! ## Extending the blowdown over the new fibre -/

noncomputable section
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
end

/-! ## Compact fibre tails in the completed topology -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}
  (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
  (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
  (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))

/-- Native target coordinates, regarded as points of the completed space. -/
def placedNative : (ℝ × ℝ) → (placedData hU e c hcont hc hzero hfix).Space :=
  fun p ↦ (placedData hU e c hcont hc hzero hfix).coordinate.symm (e.symm p)

/-- The native target-coordinate inclusion is continuous. -/
theorem continuous_placedNative : Continuous (placedNative hU e c hcont hc hzero hfix) :=
  (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)

@[simp] theorem placedNative_origin :
    placedNative hU e c hcont hc hzero hfix (0, 1) =
      (placedData hU e c hcont hc hzero hfix).fibre fibreZero := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
  change (e.symm (0, 1) : Y) = (e.symm (verticalRay fibreZero) : Y)
  rw [verticalRay_zero]

@[simp] theorem placedNative_relativeMap (p : ℝ × ℝ) :
    placedNative hU e c hcont hc hzero hfix (relativeMap c p) =
      (placedData hU e c hcont hc hzero hfix).old (e.symm p) := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
  change (e.symm (relativeMap c p) : Y) =
    RelativeOpenEmbedding.extend (chartSlit e c) (e.symm p)
  rw [RelativeOpenEmbedding.extend_apply_mem]
  simp only [chartSlit, Homeomorph.apply_symm_apply]

/-- Uniform coordinate control sends every point of a whole envelope into each neighborhood
of the newly inserted origin in the completed topology. -/
theorem placed_native_eventually_subset (B : ℕ → Set (ℝ × ℝ))
    (hx : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, |p.1| < ε)
    (hy : ∀ R : ℝ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, R ≤ p.2)
    (hflat : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 < ε)
    {W : Set (placedData hU e c hcont hc hzero hfix).Space}
    (hW : W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop,
      (fun p : ℝ × ℝ ↦ (placedData hU e c hcont hc hzero hfix).old (e.symm p)) '' B n ⊆ W := by
  have hpre : placedNative hU e c hcont hc hzero hfix ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply (continuous_placedNative hU e c hcont hc hzero hfix).continuousAt.preimage_mem_nhds
    simpa only [placedNative_origin] using hW
  filter_upwards [relativeMap_eventually_subset c hc B hx hy hflat hpre] with n hn
  rintro _ ⟨p, hp, rfl⟩
  have := hn (mem_image_of_mem (relativeMap c) hp)
  simpa only [mem_preimage, placedNative_relativeMap] using this

omit hU e c hcont hc hzero hfix in
/-- Containment for a cofinal sequence of fibre heads implies containment for every compact
subset of the half-open interval. -/
theorem compactTail_of_cofinal_heads {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans hhead_n

omit hU e c hcont hc hzero hfix in
/-- The same compact-tail reduction allows the rank-selected subset of a ladder. -/
theorem compactTail_of_cofinal_heads_selected {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z) (active : ℕ → Prop)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, active n → f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, active n → f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  intro hactive
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans (hhead_n hactive)

/-- A concrete increasing sequence of compact initial heads exhausting the half-open fibre. -/
def exhaustingHead (n : ℕ) : Fibre := fibreHalfLineOrder.symm ⟨n, Nat.cast_nonneg n⟩

/-- Every compact fibre head is eventually contained in this explicit exhaustion. -/
theorem cofinal_exhaustingHead (s : Fibre) : ∀ᶠ n : ℕ in atTop, s ≤ exhaustingHead n := by
  obtain ⟨N, hN⟩ := exists_nat_ge (fibreHalfLineOrder s : ℝ)
  filter_upwards [eventually_ge_atTop N] with n hn
  apply fibreHalfLineOrder.le_iff_le.mp
  change (fibreHalfLineOrder s : ℝ) ≤ (fibreHalfLineOrder (exhaustingHead n) : ℝ)
  simp only [exhaustingHead, OrderIso.apply_symm_apply]
  exact hN.trans (by exact_mod_cast hn)

end TopologyByExample.PrueferAttachment
end

/-! ## Closed origins and density in the completed attachment -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- The explicit slit map has dense range: only part of one vertical line is removed. -/
theorem denseRange_relativeMap (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : DenseRange (relativeMap c) := by
  have hd : Dense (({0}ᶜ : Set ℝ) ×ˢ (univ : Set ℝ)) :=
    (dense_compl_singleton (0 : ℝ)).prod dense_univ
  apply hd.mono
  intro p hp
  rw [range_relativeMap c hc]
  exact Or.inl (lt_of_le_of_ne (hc p.1) (fun h ↦ hp.1 ((hzero p.1).mp h.symm)))

/-- Extending a dense-range local map by the identity preserves density of the range. -/
theorem denseRange_extend {g : U → U} (hg : DenseRange g) :
    DenseRange (RelativeOpenEmbedding.extend g) := by
  apply dense_iff_inter_open.mpr
  intro W hW hne
  obtain ⟨y, hy⟩ := hne
  by_cases hyU : y ∈ U
  · obtain ⟨p, hp⟩ := hg.exists_mem_open
      (hW.preimage continuous_subtypeVal) ⟨⟨y, hyU⟩, hy⟩
    exact ⟨g p, hp, ⟨p, RelativeOpenEmbedding.extend_apply_mem g p⟩⟩
  · exact ⟨y, hy, ⟨y, RelativeOpenEmbedding.extend_apply_notMem g hyU⟩⟩

/-- The old stage is dense in the completed topology. -/
theorem denseRange_placed_old (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    DenseRange (placedData hU e c hcont hc hzero hfix).old := by
  have hg : DenseRange (chartSlit e c) := e.symm.surjective.denseRange.comp
    ((denseRange_relativeMap c hc hzero).comp e.surjective.denseRange
      (isOpenEmbedding_relativeMap c hcont hc).continuous) e.symm.continuous
  have hD := denseRange_extend hg
  have h := (placedData hU e c hcont hc hzero hfix).coordinate.symm.surjective.denseRange.comp
    hD (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous
  convert h using 1
  funext y
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [SlitCompletion.Data.coordinate_old, Function.comp_apply, Homeomorph.apply_symm_apply]
  rfl

/-- A closed set fixed by the ambient old map stays closed in the completed carrier. -/
theorem isClosed_old_image_of_fixed {T : Type*} [TopologicalSpace T]
    (D : SlitCompletion.Data Y T) {R : Set Y} (hR : IsClosed R)
    (hfix : EqOn D.oldMap id R) : IsClosed (D.old '' R) := by
  have he : D.old '' R = D.coordinate.symm '' R := by
    apply image_congr
    intro y hy
    apply D.coordinate.injective
    simpa only [SlitCompletion.Data.coordinate_old, Homeomorph.apply_symm_apply, id_eq]
      using hfix hy
  rw [he]
  exact D.coordinate.symm.isClosedMap _ hR

/-- Compact selected origin pieces may acquire only the newly inserted origin as a limit.
The old origins outside the joined plane remain a separate closed set. -/
theorem isClosed_placed_origins [T2Space Y] (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))
    {O : Set Y} (hO : IsClosed O) (C : ℕ → Set Y) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ U = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (placedData hU e c hcont hc hzero hfix).old '' C n ⊆ W) :
    IsClosed (insert ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)
      ((placedData hU e c hcont hc hzero hfix).old '' O)) := by
  let D := placedData hU e c hcont hc hzero hfix
  let : T2Space D.Space := D.coordinate.isEmbedding.t2Space
  have htailClosed : IsClosed (insert (D.fibre fibreZero) (⋃ n, D.old '' C n)) :=
    isClosed_adjoin_convergent_family _
      (fun n ↦ (hC n).image D.isOpenEmbedding_old.continuous) _ htail
  have hrest : IsClosed (D.old '' (O \ U)) :=
    isClosed_old_image_of_fixed D (hO.inter hU.isClosed_compl) (fun y hy ↦
      RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) hy.2)
  have he : insert (D.fibre fibreZero) (D.old '' O) =
      insert (D.fibre fibreZero) (⋃ n, D.old '' C n) ∪ (D.old '' (O \ U)) := by
    rw [← image_iUnion, ← htrace, insert_union, ← image_union]
    congr 2
    exact (inter_union_sdiff O U).symm
  rw [he]
  exact htailClosed.union hrest

end TopologyByExample.PrueferAttachment
end

/-! ## A flat coefficient on escaping longitude bands -/

noncomputable section
open Set Topology Filter Metric

namespace TopologyByExample.PrueferAttachment

variable {ι : Type*}

/-- The real line with its central cut removed. -/
abbrev PuncturedLongitude := {x : ℝ // x ≠ 0}

/-- The vertical axis and the prescribed upper rays over the longitude bands. -/
def coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 = 0 ∨ ∃ i, p.1 ∈ K i ∧ ε i ≤ p.2}

/-- Local finiteness away from the central cut makes the barrier closed, even if all bands
accumulate at the cut. The included vertical axis absorbs that possible accumulation. -/
theorem isClosed_coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) :
    IsClosed (coefficientBarrier K ε) := by
  let f : PuncturedLongitude × ℝ → ℝ × ℝ := Prod.map Subtype.val id
  have hopen : IsOpen {x : ℝ | x ≠ 0} := isClosed_singleton.isOpen_compl
  have hf : IsOpenEmbedding f := hopen.isOpenEmbedding_subtypeVal.prodMap .id
  let D : ι → Set (PuncturedLongitude × ℝ) := fun i ↦
    ((Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) ×ˢ Ici (ε i)
  have hD : IsClosed (⋃ i, D i) :=
    (hloc.prod_right (fun i ↦ Ici (ε i))).isClosed_iUnion fun i ↦
      ((hK i).preimage continuous_subtypeVal).prod isClosed_Ici
  have heq : (coefficientBarrier K ε)ᶜ = f '' (⋃ i, D i)ᶜ := by
    ext p
    constructor
    · intro hp
      have hx : p.1 ≠ 0 := fun hx ↦ hp (Or.inl hx)
      refine ⟨(⟨p.1, hx⟩, p.2), ?_, rfl⟩
      intro hd
      obtain ⟨i, hi⟩ := mem_iUnion.mp hd
      exact hp (Or.inr ⟨i, hi.1, hi.2⟩)
    · rintro ⟨⟨x, y⟩, hxy, rfl⟩ (hx | ⟨i, hi, hε⟩)
      · exact x.property hx
      · exact hxy (mem_iUnion.mpr ⟨i, ⟨hi, hε⟩⟩)
  rw [← isOpen_compl_iff, heq]
  exact hf.isOpenMap _ hD.isOpen_compl

/-- Distance to the barrier, measured along the horizontal axis. -/
def flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) : ℝ :=
  infDist (x, 0) (coefficientBarrier K ε)

/-- The flat coefficient is continuous without any positivity or finiteness hypotheses. -/
theorem continuous_flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) :
    Continuous (flatCoefficient K ε) :=
  (continuous_infDist_pt (coefficientBarrier K ε)).comp
    (continuous_id.prodMk continuous_const)

/-- Distances give a nonnegative coefficient. -/
theorem flatCoefficient_nonneg (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    0 ≤ flatCoefficient K ε x := infDist_nonneg

/-- A positive height on every band ensures that the coefficient vanishes only at the cut. -/
theorem flatCoefficient_eq_zero_iff (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (hε : ∀ i, 0 < ε i) (x : ℝ) : flatCoefficient K ε x = 0 ↔ x = 0 := by
  have hne : (coefficientBarrier K ε).Nonempty := ⟨(0, 0), Or.inl rfl⟩
  rw [flatCoefficient, ← (isClosed_coefficientBarrier K ε hK hloc).mem_iff_infDist_zero hne]
  constructor
  · rintro (hx | ⟨i, _, hi⟩)
    · exact hx
    · exact False.elim (not_le_of_gt (hε i) hi)
  · exact Or.inl

/-- The coefficient is at most the prescribed height on each band. -/
theorem flatCoefficient_le (K : ι → Set ℝ) (ε : ι → ℝ)
    (hε : ∀ i, 0 < ε i) {i : ι} {x : ℝ} (hx : x ∈ K i) :
    flatCoefficient K ε x ≤ ε i := by
  have hmem : (x, ε i) ∈ coefficientBarrier K ε := Or.inr ⟨i, hx, le_rfl⟩
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, dist_self, Real.dist_eq, zero_sub,
    abs_neg, abs_of_pos (hε i), max_eq_right (hε i).le] using hdist

/-- Distance to the included vertical axis also bounds the coefficient by the longitude. -/
theorem flatCoefficient_le_abs (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    flatCoefficient K ε x ≤ |x| := by
  have hmem : (0, 0) ∈ coefficientBarrier K ε := Or.inl rfl
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, Real.dist_eq, sub_zero, abs_zero,
    max_eq_left (abs_nonneg x)] using hdist

/-- Arbitrary positive error bounds can be imposed on the quadratic coefficient term over
compact sets in the longitude bands. Compactness supplies the required finite height bounds. -/
theorem exists_flatCoefficient_control (K : ι → Set ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (B : ι → Set (ℝ × ℝ)) (hB : ∀ i, IsCompact (B i))
    (hBK : ∀ i, ∀ p ∈ B i, p.1 ∈ K i) (δ : ι → ℝ) (hδ : ∀ i, 0 < δ i) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ i, ∀ p ∈ B i, c p.1 * (max p.2 0) ^ 2 ≤ δ i) := by
  choose R hR hbound using fun i ↦
    ((hB i).image continuous_snd).isBounded.subset_ball_lt 0 0
  let ε := fun i ↦ δ i / (1 + (R i) ^ 2)
  have hden : ∀ i, 0 < 1 + (R i) ^ 2 := fun i ↦ by positivity
  have hε : ∀ i, 0 < ε i := fun i ↦ div_pos (hδ i) (hden i)
  refine ⟨flatCoefficient K ε, continuous_flatCoefficient K ε,
    flatCoefficient_nonneg K ε, flatCoefficient_eq_zero_iff K ε hK hloc hε,
    flatCoefficient_le_abs K ε, ?_⟩
  intro i p hp
  have hy : |p.2| < R i := by
    simpa only [mem_ball, Real.dist_eq, sub_zero] using hbound i ⟨p, hp, rfl⟩
  have hmax : 0 ≤ max p.2 0 := le_max_right _ _
  have hmaxR : max p.2 0 ≤ R i :=
    max_le ((le_abs_self _).trans hy.le) (hR i).le
  have hsquare : (max p.2 0) ^ 2 ≤ 1 + (R i) ^ 2 := by nlinarith
  have hcle := flatCoefficient_le K ε hε (hBK i p hp)
  have hprod : flatCoefficient K ε p.1 * (1 + (R i) ^ 2) ≤ δ i :=
    (le_div_iff₀ (hden i)).mp hcle
  exact (mul_le_mul_of_nonneg_left hsquare (flatCoefficient_nonneg K ε p.1)).trans hprod

/-- For a sequence of compact sets in escaping longitude bands, one coefficient makes the
quadratic correction tend uniformly to zero along every selection of points from those sets. -/
theorem exists_flatCoefficient_tendsto (K : ℕ → Set ℝ)
    (hK : ∀ n, IsClosed (K n))
    (hloc : LocallyFinite fun n ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K n)
    (B : ℕ → Set (ℝ × ℝ)) (hB : ∀ n, IsCompact (B n))
    (hBK : ∀ n, ∀ p ∈ B n, p.1 ∈ K n) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ n, ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1)) ∧
      (∀ p : ℕ → ℝ × ℝ, (∀ n, p n ∈ B n) →
        Tendsto (fun n ↦ c (p n).1 * (max (p n).2 0) ^ 2) atTop (𝓝 0)) := by
  obtain ⟨c, hc, hc0, hczero, hcabs, hcontrol⟩ :=
    exists_flatCoefficient_control K hK hloc B hB hBK
      (fun n ↦ 1 / ((n : ℝ) + 1)) (fun n ↦ by positivity)
  refine ⟨c, hc, hc0, hczero, hcabs, hcontrol, ?_⟩
  intro p hp
  exact squeeze_zero (fun n ↦ mul_nonneg (hc0 _) (sq_nonneg _))
    (fun n ↦ hcontrol n (p n) (hp n)) tendsto_one_div_add_atTop_nhds_zero_nat

end TopologyByExample.PrueferAttachment
end

/-! ## Strip gates on compact fibre envelopes -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]

/-- The right cap is an open sector in which the rectangular gauge is horizontal. -/
def rightCap (δ : ℝ) : Set (ℝ × ℝ) :=
  {p | 0 < p.1 ∧ p.1 < δ ∧ |p.2| < p.1}

/-- The cap sector is open. -/
theorem isOpen_rightCap (δ : ℝ) : IsOpen (rightCap δ) :=
  (isOpen_lt continuous_const continuous_fst).inter
    ((isOpen_lt continuous_fst continuous_const).inter
      (isOpen_lt continuous_snd.abs continuous_fst))

/-- A positive cap contains a point on the horizontal axis. -/
theorem rightCap_nonempty {δ : ℝ} (hδ : 0 < δ) : (rightCap δ).Nonempty := by
  refine ⟨(δ / 2, 0), half_pos hδ, half_lt_self hδ, ?_⟩
  simpa using half_pos hδ

/-- A dense open set supplies a full coordinate rectangle in every positive right cap. -/
theorem exists_rightCap_rectangle {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) {δ : ℝ} (hδ : 0 < δ) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧
      Ioo a b ×ˢ Ioo c d ⊆ rightCap δ ∩ f ⁻¹' M := by
  obtain ⟨p, hpM, hp⟩ := (hdense.preimage hf.isOpenMap).exists_mem_open
    (isOpen_rightCap δ) (rightCap_nonempty hδ)
  have hnhds : rightCap δ ∩ f ⁻¹' M ∈ 𝓝 p :=
    ((isOpen_rightCap δ).inter (hM.preimage hf.continuous)).mem_nhds ⟨hp, hpM⟩
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp hnhds
  obtain ⟨a, b, hpab, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp hu
  obtain ⟨c, d, hpcd, hcd⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  exact ⟨a, b, c, d, hpab.1.trans hpab.2, hpcd.1.trans hpcd.2,
    (prod_mono hab hcd).trans huv⟩

/-- On a cap rectangle, a fibre envelope is cut out by one vertical inequality. -/
theorem mem_fibreTube_rightCap (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {p : ℝ × ℝ} {δ ε : ℝ} (hp : p ∈ rightCap δ) :
    (planeCoordinate e).symm p ∈ fibreTube e t ε ↔ p.1 ≤ ε := by
  rw [fibreTube_eq_sublevel]
  exact (congrArg (fun r : ℝ ↦ r ≤ ε)
    (fibreGauge_right_cap e t p hp.1.le hp.2.2.le)).to_iff

variable {A : Type*} [T2Space Y] [TopologicalSpace A] [Countable A]

/-- A compact fibre head has a small envelope with compact clopen origin trace and a
rectangular strip gate crossing its right edge. The entire gate lies in the prescribed
dense open strip, and the tube is exactly its left-hand part in these coordinates. -/
theorem exists_originEnvelope_gate (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U M : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U)
    (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε a b c d : ℝ, 0 < ε ∧ a < ε ∧ ε < b ∧ c < d ∧
      j '' fibreTube e t ε ⊆ U ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) ∧
      (∀ p ∈ Ioo a b ×ˢ Ioo c d, j ((planeCoordinate e).symm p) ∈ M) ∧
      (∀ p ∈ Ioo a b ×ˢ Ioo c d,
        (planeCoordinate e).symm p ∈ fibreTube e t ε ↔ p.1 ≤ ε) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  let f := j ∘ (planeCoordinate e).symm
  obtain ⟨a, b, c, d, hab, hcd, hrect⟩ := exists_rightCap_rectangle
    (hj.comp (planeCoordinate e).symm.isOpenEmbedding) hM hdense hδ
  let B := fibreGauge e t '' (j ⁻¹' range o)
  have hB : B.Countable := ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, hεB⟩ := exists_width_avoiding_interval hB hab
  have hmid : (c + d) / 2 ∈ Ioo c d := by constructor <;> linarith
  have hcap := (hrect (show (ε, (c + d) / 2) ∈ Ioo a b ×ˢ Ioo c d from ⟨hε, hmid⟩)).1
  have hcompact : IsCompact (j '' fibreTube e t ε) :=
    (isCompact_fibreTube e t ε).image hj.continuous
  have hsub : j '' fibreTube e t ε ⊆ U := by
    rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hcap.2.1.le
  have htrace : o ⁻¹' (j '' fibreTube e t ε) =
      o ⁻¹' (j '' {p | fibreGauge e t p < ε}) := by
    ext a
    constructor
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      have hle : fibreGauge e t p ≤ ε := by rwa [fibreTube_eq_sublevel] at hp
      apply hle.lt_of_ne
      intro heq
      exact hεB ⟨p, ⟨a, hpa.symm⟩, heq⟩
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      rw [fibreTube_eq_sublevel]
      exact le_of_lt (show fibreGauge e t p < ε from hp)
  refine ⟨ε, a, b, c, d, hcap.1, hε.1, hε.2, hcd, hsub,
    ⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
    ho.isCompact_preimage hcompact, ?_, ?_⟩
  · rw [htrace]
    exact (hj.isOpenMap _ (isOpen_lt (continuous_fibreGauge e t) continuous_const)).preimage
      ho.continuous
  · exact fun p hp ↦ (hrect hp).2
  · exact fun p hp ↦ mem_fibreTube_rightCap e t (hrect hp).1

end TopologyByExample.PrueferAttachment
end

/-! ## Moving compact fibre envelopes into the strip -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- An open Cartesian rectangle has an explicit plane coordinate. -/
def rectanglePlaneCoordinate {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (Ioo a b ×ˢ Ioo c d) ≃ₜ (ℝ × ℝ) :=
  (Homeomorph.Set.prod _ _).trans
    ((SeparatedRealSubsets.intervalReal a b hab).prodCongr
      (SeparatedRealSubsets.intervalReal c d hcd))

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- A compact set in an open plane can be moved into any nonempty relatively open patch,
with every point outside the plane fixed. -/
theorem exists_compression_into_open {V B K : Set Y} (hV : IsOpen V)
    (e : V ≃ₜ ℝ × ℝ) (hK : IsCompact K) (hKV : K ⊆ V)
    (hB : IsOpen B) (hne : (V ∩ B).Nonempty) :
    ∃ h : Y ≃ₜ Y, EqOn h id Vᶜ ∧ h '' K ⊆ B := by
  obtain ⟨p, hpV, hpB⟩ := hne
  let q : V := ⟨p, hpV⟩
  let e' := e.trans (Homeomorph.addRight (-e q))
  have hcenter : (e'.symm 0 : Y) = p := by
    have : e' q = 0 := by simp [e']
    have heq : e'.symm 0 = q := e'.injective (by rw [e'.apply_symm_apply, this])
    exact congrArg Subtype.val heq
  apply BrownMonotone.exists_compression_of_open_chart hV e' hK hKV
  rw [hcenter]
  exact hB.mem_nhds hpB

/-- A transported open rectangle is a plane without any ambient straightening hypothesis. -/
def transportedRectangleCoordinate {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (f '' (Ioo a b ×ˢ Ioo c d)) ≃ₜ (ℝ × ℝ) :=
  (hf.isEmbedding.homeomorphImage _).symm.trans (rectanglePlaneCoordinate hab hcd)

/-- A compact set in a transported coordinate rectangle can be moved into a dense open
set, while fixing the complement of that rectangle. -/
theorem exists_rectangle_compression {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    {K M : Set Y} (hK : IsCompact K)
    (hKV : K ⊆ f '' (Ioo a b ×ˢ Ioo c d)) (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (f '' (Ioo a b ×ˢ Ioo c d))ᶜ ∧ h '' K ⊆ M := by
  have hV : IsOpen (f '' (Ioo a b ×ˢ Ioo c d)) :=
    hf.isOpenMap _ (isOpen_Ioo.prod isOpen_Ioo)
  have hne : (f '' (Ioo a b ×ˢ Ioo c d)).Nonempty :=
    ((nonempty_Ioo.mpr hab).prod (nonempty_Ioo.mpr hcd)).image f
  exact exists_compression_into_open hV (transportedRectangleCoordinate hf hab hcd)
    hK hKV hM (hdense.inter_open_nonempty _ hV hne)

variable {X : Type*} [TopologicalSpace X]

/-- A smaller closed fibre tube lies in the open rectangle of every larger width. -/
theorem fibreTube_subset_open_rectangle (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {ε η : ℝ} (hεη : ε < η) :
    fibreTube e t ε ⊆ planeCoordinate e ⁻¹'
      (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
  intro p hp
  rcases hp with ⟨⟨hx, hx'⟩, hy, hy'⟩
  exact ⟨⟨by linarith, hx'.trans_lt hεη⟩, by linarith, hy'.trans_lt hεη⟩

/-- A compact fibre envelope can be moved wholly into the dense open strip by a motion
supported in any strictly larger tube. This constructs the motion from retained coordinates. -/
theorem exists_fibreTube_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {ε η : ℝ} (hε : 0 < ε) (hεη : ε < η)
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M := by
  let f := j ∘ (planeCoordinate e).symm
  have hf : IsOpenEmbedding f := hj.comp (planeCoordinate e).symm.isOpenEmbedding
  have hη : 0 < η := hε.trans hεη
  have hu : (0 : ℝ) ≤ fibreHalfLine t := (fibreHalfLine t).property
  have hab : -(fibreHalfLine t : ℝ) - η < η := by
    linarith
  have hcd : -η < η := by linarith
  have hKV : j '' fibreTube e t ε ⊆
      f '' (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨planeCoordinate e p, fibreTube_subset_open_rectangle e t hεη hp, by simp [f]⟩
  obtain ⟨h, hfix, hinto⟩ := exists_rectangle_compression hf hab hcd
    ((isCompact_fibreTube e t ε).image hj.continuous) hKV hM hdense
  refine ⟨h, ?_, hinto⟩
  intro y hy
  apply hfix
  rintro ⟨p, hp, rfl⟩
  apply hy
  refine ⟨(planeCoordinate e).symm p, ?_, rfl⟩
  rw [fibreTube, mem_preimage, Homeomorph.apply_symm_apply]
  exact ⟨⟨hp.1.1.le, hp.1.2.le⟩, hp.2.1.le, hp.2.2.le⟩

variable {A : Type*} [TopologicalSpace A] [Countable A]

/-- Inside any prescribed neighborhood, a fibre envelope can be moved into the strip
while fixing all origins outside that envelope. The motion also fixes the complement of
a larger compact envelope contained in the prescribed neighborhood. -/
theorem exists_origin_preserving_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U M : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U)
    (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε η : ℝ, ∃ h : Y ≃ₜ Y, 0 < ε ∧ ε < η ∧
      j '' fibreTube e t η ⊆ U ∧
      o ⁻¹' (j '' fibreTube e t ε) = o ⁻¹' (j '' fibreTube e t η) ∧
      EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M ∧
      (∀ a, o a ∉ j '' fibreTube e t ε → h (o a) = o a) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  have hB : (fibreGauge e t '' (j ⁻¹' range o)).Countable :=
    ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, havoid⟩ := exists_width_avoiding hB hδ
  obtain ⟨η, hεη, hηδ, htrace⟩ := exists_larger_width_same_trace e t hj ho hε.2 havoid
  obtain ⟨h, hfix, hinto⟩ := exists_fibreTube_compression e t hj hε.1 hεη hM hdense
  refine ⟨ε, η, h, hε.1, hεη, ?_, htrace, hfix, hinto, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hηδ.le
  · intro a ha
    apply hfix
    intro hamem
    exact ha (show a ∈ o ⁻¹' (j '' fibreTube e t ε) from htrace.symm ▸ hamem)

end TopologyByExample.PrueferAttachment
end

/-! ## Simultaneous motions in disjoint locally finite supports -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {ι : Type*} [TopologicalSpace Y]

/-- Apply the motion belonging to the unique open piece containing the point, if there is one. -/
def disjointMotionMap (U : ι → Set Y) (h : ι → Y ≃ₜ Y) (x : Y) : Y := by
  classical
  exact if hx : ∃ i, x ∈ U i then h hx.choose x else x

/-- On each disjoint piece, the simultaneous map agrees with its prescribed motion. -/
theorem disjointMotionMap_apply_mem {U : ι → Set Y}
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j)) (h : ι → Y ≃ₜ Y)
    {i : ι} {x : Y} (hx : x ∈ U i) : disjointMotionMap U h x = h i x := by
  classical
  have hex : ∃ j, x ∈ U j := ⟨i, hx⟩
  have hi : hex.choose = i := by
    by_contra hne
    exact (Set.disjoint_left.1 (hdis hne)) hex.choose_spec hx
  simp only [disjointMotionMap, dite_eq_left hex, hi]

/-- A point outside every piece is fixed. -/
theorem disjointMotionMap_apply_notMem (U : ι → Set Y) (h : ι → Y ≃ₜ Y)
    {x : Y} (hx : ∀ i, x ∉ U i) : disjointMotionMap U h x = x := by
  classical
  simp only [disjointMotionMap, show ¬(∃ i, x ∈ U i) from fun ⟨i, hi⟩ ↦ hx i hi,
    dite_false]

/-- Outside every closed support, the simultaneous map is the identity. -/
theorem disjointMotionMap_eq_of_notMem (U K : ι → Set Y) (h : ι → Y ≃ₜ Y)
    (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotionMap U h x = x := by
  classical
  unfold disjointMotionMap
  split_ifs with hex
  · exact hfix hex.choose (hx hex.choose)
  · rfl

/-- The simultaneous map is continuous, including at points outside all open pieces. -/
theorem continuous_disjointMotionMap {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Continuous (disjointMotionMap U h) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    apply (h i).continuous.continuousAt.congr_of_eventuallyEq
    filter_upwards [(hU i).mem_nhds hxi] with y hy
    exact disjointMotionMap_apply_mem hdis h hy
  · have hxK : x ∈ (⋃ i, K i)ᶜ := by
      intro hxK
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
      exact hx ⟨i, hKU i hi⟩
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [(hlocal.isClosed_iUnion hK).isOpen_compl.mem_nhds hxK] with y hy
    exact disjointMotionMap_eq_of_notMem U K h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))

/-- Fixing the complement of a closed support is preserved by inversion. -/
theorem symm_eqOn_compl {K : Set Y} (h : Y ≃ₜ Y) (hfix : EqOn h id Kᶜ) :
    EqOn h.symm id Kᶜ := by
  intro x hx
  apply h.injective
  simpa only [h.apply_symm_apply, id_eq] using (hfix hx).symm

/-- Simultaneously performing the inverse motions reverses the simultaneous map. -/
theorem disjointMotionMap_leftInverse {U K : ι → Set Y}
    (hKU : ∀ i, K i ⊆ U i) (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Function.LeftInverse (disjointMotionMap U fun i ↦ (h i).symm) (disjointMotionMap U h) := by
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    have hfixU : EqOn (h i) id (U i)ᶜ := fun y hy ↦ hfix i (fun hyK ↦ hy (hKU i hyK))
    have himage := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixU
    have hmem : h i x ∈ U i := himage ▸ mem_image_of_mem (h i) hxi
    rw [disjointMotionMap_apply_mem hdis h hxi,
      disjointMotionMap_apply_mem hdis (fun i ↦ (h i).symm) hmem]
    exact (h i).symm_apply_apply x
  · have hnot : ∀ i, x ∉ U i := fun i hi ↦ hx ⟨i, hi⟩
    rw [disjointMotionMap_apply_notMem U h hnot,
      disjointMotionMap_apply_notMem U (fun i ↦ (h i).symm) hnot]

/-- Simultaneous homeomorphisms on disjoint open pieces with locally finite closed supports. -/
def disjointMotion {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) : Y ≃ₜ Y where
  toFun := disjointMotionMap U h
  invFun := disjointMotionMap U fun i ↦ (h i).symm
  left_inv := disjointMotionMap_leftInverse hKU hdis h hfix
  right_inv := disjointMotionMap_leftInverse hKU hdis (fun i ↦ (h i).symm)
    (fun i ↦ symm_eqOn_compl (h i) (hfix i))
  continuous_toFun := continuous_disjointMotionMap hU hK hKU hlocal hdis h hfix
  continuous_invFun := continuous_disjointMotionMap hU hK hKU hlocal hdis
    (fun i ↦ (h i).symm) (fun i ↦ symm_eqOn_compl (h i) (hfix i))

/-- The glued homeomorphism retains every prescribed local motion. -/
theorem disjointMotion_apply_mem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {i : ι} {x : Y} (hx : x ∈ U i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = h i x :=
  disjointMotionMap_apply_mem hdis h hx

/-- The glued homeomorphism fixes the complement of the union of its closed supports. -/
theorem disjointMotion_eq_of_notMem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = x :=
  disjointMotionMap_eq_of_notMem U K h hfix hx

end TopologyByExample.PrueferAttachment
end

/-! ## Supported motions preserve a missing end -/

section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Z]
  {π : Y → Z} {z : Z} {V K : ℕ → Set Y} {H : Y → Y}

/-- A neighborhood of the missing end can be tightened so that the motion takes its
inverse image into the inverse image of the original neighborhood. -/
theorem motion_end_neighborhood (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {U : Set Z} (hU : U ∈ 𝓝 z) :
    ∃ W ∈ 𝓝 z, π ⁻¹' W ⊆ (π ∘ H) ⁻¹' U := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hshrink U hU)
  let F := ⋃ n ∈ Finset.range N, K n
  have hF : IsCompact F := (Finset.range N).isCompact_biUnion fun n _ ↦ hK n
  have hzF : z ∉ π '' F := fun ⟨y, _, hy⟩ ↦ hz ⟨y, hy⟩
  refine ⟨U ∩ (π '' F)ᶜ, inter_mem hU ((hF.image hπ).isClosed.isOpen_compl.mem_nhds hzF), ?_⟩
  intro y hy
  by_cases hmem : y ∈ ⋃ n, K n
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    have hNn : N ≤ n := by
      by_contra hlt
      apply hy.2
      refine ⟨y, ?_, rfl⟩
      exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (lt_of_not_ge hlt), hn⟩⟩
    exact hN n hNn (hpres n (hKV n hn))
  · change π (H y) ∈ U
    rw [hfix hmem]
    exact hy.1

/-- A supported region-preserving motion preserves convergence to the missing end. -/
theorem tendsto_motion_end (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {A : Type*} {l : Filter A} {u : A → Y} (hu : Tendsto (π ∘ u) l (𝓝 z)) :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) := by
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨W, hW, hWU⟩ := motion_end_neighborhood hπ hz hK hKV hshrink hfix hpres hU
  filter_upwards [hu hW] with a ha
  exact hWU ha

/-- A homeomorphism preserving each region preserves convergence to the missing end in
both directions. Compact supports give the required control even when regions are not compact. -/
theorem tendsto_motion_end_iff (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (H : Y ≃ₜ Y) (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n)
    {A : Type*} {l : Filter A} {u : A → Y} :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) ↔ Tendsto (π ∘ u) l (𝓝 z) := by
  have hmaps : ∀ n, MapsTo H (V n) (V n) :=
    fun n y hy ↦ hpres n ▸ mem_image_of_mem H hy
  have hmapsInv : ∀ n, MapsTo H.symm (V n) (V n) := by
    intro n y hy
    obtain ⟨x, hx, hxy⟩ := (show y ∈ H '' V n from (hpres n).symm ▸ hy)
    simpa only [← hxy, H.symm_apply_apply] using hx
  constructor
  · intro hu
    have ht := tendsto_motion_end hπ hz hK hKV hshrink (symm_eqOn_compl H hfix) hmapsInv hu
    simpa only [Function.comp_def, H.symm_apply_apply] using ht
  · exact tendsto_motion_end hπ hz hK hKV hshrink hfix hmaps

end TopologyByExample.PrueferAttachment
end

/-! ## Joining locally finite fibre envelopes through the strip -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {A : Type*} {ι : Type*}
  [TopologicalSpace Y] [T2Space Y] [TopologicalSpace A] [Countable A]
  {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

/-- A disjoint locally finite family of fibre envelopes can be moved into the dense strip
by one homeomorphism. Every origin outside the selected envelopes stays fixed. -/
theorem exists_simultaneous_fibreTube_compression
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      (∀ i, H '' (j i '' fibreTube (e i) (t i) (ε i)) ⊆ M ∩ V i) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ a, (∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i)) → H (o a) = o a) ∧
      ∃ K : ι → Set Y, (∀ i, IsCompact (K i) ∧ K i ⊆ V i) ∧
        EqOn H id (⋃ i, K i)ᶜ ∧ (∀ i, H '' V i = V i) := by
  choose ε η h hε hεη hsub htrace hfix hinto horigin using fun i ↦
    exists_origin_preserving_compression (e i) (t i) (hj i) ho (hV i) (hhead i) hM hdense
  let K := fun i ↦ j i '' fibreTube (e i) (t i) (η i)
  have hK : ∀ i, IsClosed (K i) := fun i ↦
    ((isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous).isClosed
  have hlocal : LocallyFinite K := hloc.subset hsub
  let H := disjointMotion hV hK hsub hlocal hdis h hfix
  have hsmall : ∀ i, j i '' fibreTube (e i) (t i) (ε i) ⊆ K i := by
    intro i
    exact image_mono (fibreTube_mono (e i) (t i) (hεη i).le)
  have htraces : ∀ i, IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
      IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) := by
    intro i
    have hcompact := (isCompact_fibreTube (e i) (t i) (ε i)).image (hj i).continuous
    have hinterior : j i '' fibreTube (e i) (t i) (ε i) ⊆ interior (K i) :=
      (image_mono (fibreTube_subset_interior (e i) (t i) (hεη i))).trans
        ((hj i).isOpenMap.image_interior_subset _)
    have heq : o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) = o ⁻¹' interior (K i) := by
      apply Subset.antisymm (preimage_mono hinterior)
      intro a ha
      have haK : o a ∈ K i := (interior_subset : interior (K i) ⊆ K i) ha
      exact (htrace i).symm ▸ (show a ∈ o ⁻¹' K i from haK)
    refine ⟨⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
      ho.isCompact_preimage hcompact⟩
    rw [heq]
    exact isOpen_interior.preimage ho.continuous
  refine ⟨ε, H, fun i ↦ ⟨hε i, (hsmall i).trans (hsub i), htraces i⟩,
    ?_, ?_, ?_, K, ?_, ?_, ?_⟩
  · intro i
    rintro _ ⟨y, hy, rfl⟩
    change disjointMotion hV hK hsub hlocal hdis h hfix y ∈ M ∩ V i
    rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix (hsub i (hsmall i hy))]
    refine ⟨hinto i (mem_image_of_mem (h i) hy), ?_⟩
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    exact hpres ▸ mem_image_of_mem (h i) (hsub i (hsmall i hy))
  · intro y hy
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    exact fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hsub i hi⟩)
  · intro a ha
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    intro i hai
    exact ha i (show a ∈ o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) from
      (htrace i).symm ▸ hai)
  · exact fun i ↦ ⟨(isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous,
      hsub i⟩
  · intro y hy
    exact disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))
  · intro i
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change disjointMotion hV hK hsub hlocal hdis h hfix x ∈ V i
      rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx]
      exact hpres ▸ mem_image_of_mem (h i) hx
    · intro hy
      obtain ⟨x, hx, hxy⟩ := (show y ∈ h i '' V i from hpres.symm ▸ hy)
      refine ⟨x, hx, ?_⟩
      exact (disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx).trans hxy

/-- Pulling back a plane by an ambient homeomorphism gives an explicit plane chart. -/
def pullbackPlaneCoordinate (H : Y ≃ₜ Y) {M : Set Y} (eM : M ≃ₜ (ℝ × ℝ)) :
    (H ⁻¹' M) ≃ₜ (ℝ × ℝ) :=
  (H.isEmbedding.homeomorphOfSubsetRange (fun y _ ↦ H.surjective y)).trans eM

omit [T2Space Y] in
/-- Every compact subset of an open plane lies in the interior of a compact coordinate
ball. In particular, finitely many joined fibre envelopes admit one tame compact enclosure. -/
theorem exists_coordinate_enclosure {G K : Set Y} (hG : IsOpen G)
    (eG : G ≃ₜ (ℝ × ℝ)) (hK : IsCompact K) (hKG : K ⊆ G) :
    ∃ r : ℝ, 0 < r ∧ K ⊆ interior (BrownMonotone.chartClosedBall eG r) ∧
      IsCompact (BrownMonotone.chartClosedBall eG r) ∧
      BrownMonotone.chartClosedBall eG r ⊆ G := by
  have hcompact : IsCompact ((Subtype.val : G → Y) ⁻¹' K) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hK (by simpa using hKG)
  obtain ⟨r, hr, hbound⟩ := (hcompact.image eG.continuous).isBounded.subset_ball_lt 0 0
  let f : ℝ × ℝ → Y := fun p ↦ (eG.symm p : Y)
  have hf : IsOpenEmbedding f := BrownMonotone.isOpenEmbedding_chart hG eG
  refine ⟨r, hr, ?_, BrownMonotone.isCompact_chartClosedBall eG r,
    BrownMonotone.chartClosedBall_subset eG r⟩
  intro y hy
  have hymem : y ∈ f '' Metric.ball 0 r := by
    refine ⟨eG ⟨y, hKG hy⟩, hbound ⟨⟨y, hKG hy⟩, hy, rfl⟩, ?_⟩
    simp [f]
  have hsub : f '' Metric.ball 0 r ⊆ BrownMonotone.chartClosedBall eG r :=
    image_mono Metric.ball_subset_closedBall
  exact interior_mono hsub ((hf.isOpenMap _ Metric.isOpen_ball).interior_eq.symm ▸ hymem)

/-- A dense open plane can be enlarged around a disjoint locally finite family of fibre
heads, with an exact origin trace and with all changes confined to their specified supports.
The resulting plane and its ambient placement are constructed by supported homeomorphisms. -/
theorem exists_joined_fibre_plane
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) (eM : M ≃ₜ (ℝ × ℝ))
    (horigins : ∀ a, o a ∉ M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      IsOpen (H ⁻¹' M) ∧ Nonempty ((H ⁻¹' M) ≃ₜ (ℝ × ℝ)) ∧
      (∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ H ⁻¹' M) ∧
      o ⁻¹' (H ⁻¹' M) = ⋃ i, o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ y, y ∉ ⋃ i, V i → (y ∈ H ⁻¹' M ↔ y ∈ M)) := by
  obtain ⟨ε, H, hε, hinto, hfix, hfixed_origins, _⟩ :=
    exists_simultaneous_fibreTube_compression e t j hj ho V hV hhead hloc hdis hM hdense
  refine ⟨ε, H, hε, hM.preimage H.continuous, ⟨pullbackPlaneCoordinate H eM⟩, ?_,
    ?_, hfix, ?_⟩
  · intro i y hy
    exact (hinto i (mem_image_of_mem H (interior_subset
      ((transported_fibreTube (e i) (t i) (hj i) (hε i).1).2 hy)))).1
  · ext a
    constructor
    · intro ha
      by_contra hnot
      have hmissing : ∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i) :=
        fun i hi ↦ hnot (mem_iUnion.mpr ⟨i, hi⟩)
      exact horigins a (by simpa only [mem_preimage, hfixed_origins a hmissing] using ha)
    · intro ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact (hinto i (mem_image_of_mem H hi)).1
  · intro y hy
    change H y ∈ M ↔ y ∈ M
    rw [hfix hy]
    rfl

end TopologyByExample.PrueferAttachment
end

end
end _Consolidated_002
