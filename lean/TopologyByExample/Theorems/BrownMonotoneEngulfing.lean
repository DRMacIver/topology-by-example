/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BrownMonotoneExtension
public import TopologyByExample.Theorems.BrownMonotoneRadial
public import Mathlib.Topology.MetricSpace.ProperSpace

/-!
# Compactly supported motions in open cells

A radial homeomorphism with bounded support can be conjugated by an open chart
and extended over the ambient space. Compact subsets of a chart can consequently
be compressed into any neighborhood of its center.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

variable {E : Type*} {X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TopologicalSpace X] [T2Space X] {U : Set X}

/-- The ambient image of a closed coordinate ball in a chart. -/
def chartClosedBall (e : U ≃ₜ E) (r : ℝ) : Set X :=
  (fun y ↦ (e.symm y : X)) '' closedBall 0 r

omit [NormedSpace ℝ E] [T2Space X] in
/-- Closed coordinate balls are compact in the ambient space. -/
theorem isCompact_chartClosedBall (e : U ≃ₜ E) (r : ℝ) :
    IsCompact (chartClosedBall e r) :=
  (isCompact_closedBall 0 r).image (continuous_subtypeVal.comp e.symm.continuous)

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- A closed coordinate ball lies inside the chart domain. -/
theorem chartClosedBall_subset (e : U ≃ₜ E) (r : ℝ) : chartClosedBall e r ⊆ U := by
  rintro _ ⟨y, _, rfl⟩
  exact (e.symm y).property

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- The inverse chart, regarded as an ambient map, is an open embedding. -/
theorem isOpenEmbedding_chart (hU : IsOpen U) (e : U ≃ₜ E) :
    IsOpenEmbedding (fun y : E ↦ (e.symm y : X)) :=
  hU.isOpenEmbedding_subtypeVal.comp e.symm.isOpenEmbedding

omit [NormedSpace ℝ E] [ProperSpace E] [T2Space X] in
/-- Membership in an ambient coordinate ball can be tested in coordinates. -/
theorem mem_chartClosedBall (e : U ≃ₜ E) (r : ℝ) (x : U) :
    (x : X) ∈ chartClosedBall e r ↔ ‖e x‖ ≤ r := by
  constructor
  · rintro ⟨y, hy, he⟩
    have hyx : e.symm y = x := Subtype.ext he
    have : y = e x := by simpa using congrArg e hyx
    simpa [this] using hy
  · intro hx
    exact ⟨e x, mem_closedBall_zero_iff.2 hx, congrArg Subtype.val (e.symm_apply_apply x)⟩

/-- A coordinate homeomorphism with bounded support extends to the ambient space. -/
def extendChartHomeomorph (hU : IsOpen U) (e : U ≃ₜ E) (h : E ≃ₜ E) (r : ℝ)
    (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y) : X ≃ₜ X :=
  extendHomeomorph hU (isCompact_chartClosedBall e r).isClosed
    (chartClosedBall_subset e r) ((e.trans h).trans e.symm) (fun x hx ↦ by
      have hn : r ≤ ‖e x‖ := (lt_of_not_ge (fun hn ↦ hx ((mem_chartClosedBall e r x).2 hn))).le
      change e.symm (h (e x)) = x
      rw [hfix _ hn, e.symm_apply_apply])

omit [NormedSpace ℝ E] in
/-- The extended coordinate motion agrees with its chart formula. -/
theorem extendChartHomeomorph_apply (hU : IsOpen U) (e : U ≃ₜ E) (h : E ≃ₜ E) (r : ℝ)
    (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y) (x : U) :
    extendChartHomeomorph hU e h r hfix x = (e.symm (h (e x)) : X) :=
  extendHomeomorph_apply_mem _ _ _ _ _ x

omit [NormedSpace ℝ E] in
/-- The extended coordinate motion fixes the complement of its coordinate support. -/
theorem extendChartHomeomorph_eq_of_notMem (hU : IsOpen U) (e : U ≃ₜ E)
    (h : E ≃ₜ E) (r : ℝ) (hfix : ∀ y : E, r ≤ ‖y‖ → h y = y)
    {x : X} (hx : x ∉ chartClosedBall e r) :
    extendChartHomeomorph hU e h r hfix x = x :=
  extendHomeomorph_eq_of_notMem _ _ _ _ _ hx

omit [ProperSpace E] in
/-- Every compact subset of a normed space can be compressed into a prescribed neighborhood
of the origin by a homeomorphism with bounded support. -/
theorem exists_radial_compression {K V : Set E} (hK : IsCompact K) (hV : V ∈ 𝓝 (0 : E)) :
    ∃ (h : E ≃ₜ E) (r : ℝ), (∀ x : E, r ≤ ‖x‖ → h x = x) ∧ h '' K ⊆ V := by
  obtain ⟨b, hb, hKb⟩ := hK.isBounded.subset_ball_lt 0 0
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  let c := ε / 2
  have hc : 0 < c := half_pos hε
  let d := max b c + 1
  have hbd : b < d := (le_max_left b c).trans_lt (lt_add_one _)
  have hcd : c < d := (le_max_right b c).trans_lt (lt_add_one _)
  let h := radialBend (E := E) 0 b c d le_rfl hb hbd hc hcd
  refine ⟨h, d, fun x hx ↦ radialBend_eq_of_le_norm 0 b c d le_rfl hb hbd hc hcd hx, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  apply hεV
  rw [mem_ball_zero_iff]
  have hn : ‖h x‖ ≤ c := (norm_radialBend_le_iff 0 b c d le_rfl hb hbd hc hcd x).2
    (mem_ball_zero_iff.1 (hKb hx)).le
  exact hn.trans_lt (half_lt_self hε)

/-- A compact subset of an open cell can be compressed into any neighborhood of its chart
center by an ambient homeomorphism fixing the complement of the cell. -/
theorem exists_compression_of_open_chart (hU : IsOpen U) (e : U ≃ₜ E)
    {K B : Set X} (hK : IsCompact K) (hKU : K ⊆ U)
    (hB : B ∈ 𝓝 (e.symm 0 : X)) :
    ∃ h : X ≃ₜ X, EqOn h id Uᶜ ∧ h '' K ⊆ B := by
  have hKsub : IsCompact ((Subtype.val : U → X) ⁻¹' K) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hK (by simpa using hKU)
  have hW : (fun y : E ↦ (e.symm y : X)) ⁻¹' B ∈ 𝓝 0 :=
    (continuous_subtypeVal.comp e.symm.continuous).continuousAt.preimage_mem_nhds hB
  obtain ⟨h, r, hfix, himage⟩ := exists_radial_compression
    (hKsub.image e.continuous) hW
  refine ⟨extendChartHomeomorph hU e h r hfix, ?_, ?_⟩
  · intro x hx
    exact extendChartHomeomorph_eq_of_notMem hU e h r hfix
      (fun hxK ↦ hx (chartClosedBall_subset e r hxK))
  · rintro _ ⟨x, hx, rfl⟩
    let z : U := ⟨x, hKU hx⟩
    have hz : h (e z) ∈ (fun y : E ↦ (e.symm y : X)) ⁻¹' B :=
      himage ⟨e z, ⟨z, hx, rfl⟩, rfl⟩
    change extendChartHomeomorph hU e h r hfix z ∈ B
    rw [extendChartHomeomorph_apply]
    exact hz

omit [T2Space X] in
/-- A homeomorphism fixing the complement of a set preserves that set. -/
theorem image_eq_self_of_eqOn_compl (h : X ≃ₜ X) {A : Set X}
    (hfix : EqOn h id Aᶜ) : h '' A = A := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    by_contra hnot
    have he : h (h x) = h x := hfix hnot
    exact hnot ((h.injective he).symm ▸ hx)
  · intro hy
    refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
    by_contra hnot
    have he : h (h.symm y) = h.symm y := hfix hnot
    rw [h.apply_symm_apply] at he
    exact hnot (he ▸ hy)

/-- Two nested open cells allow a compact subset of the outer cell to be engulfed by the
inner cell while fixing a prescribed compact subset of the inner cell. The coordinate centers
are assumed to agree; translating the outer coordinates gives this normalization. -/
theorem exists_engulfing_of_center_eq {V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ⊆ V) (eU : U ≃ₜ E) (eV : V ≃ₜ E)
    (hcenter : (eU.symm 0 : X) = (eV.symm 0 : X))
    {K L : Set X} (hK : IsCompact K) (hKU : K ⊆ U) (hL : IsCompact L) (hLV : L ⊆ V) :
    ∃ h : X ≃ₜ X, EqOn h id K ∧ EqOn h id Vᶜ ∧ L ⊆ h '' U := by
  let f : E → X := fun y ↦ (eV.symm y : X)
  have hf : IsOpenEmbedding f := isOpenEmbedding_chart hV eV
  have hzero : f 0 ∈ U := by
    change (eV.symm 0 : X) ∈ U
    rw [← hcenter]
    exact (eU.symm 0).property
  have hW : f ⁻¹' U ∈ 𝓝 (0 : E) := hf.continuous.continuousAt.preimage_mem_nhds
    (hU.mem_nhds hzero)
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 hW
  let r := ε / 2
  let s := r / 2
  have hr : 0 < r := half_pos hε
  have hs : 0 < s := half_pos hr
  have hsr : s < r := half_lt_self hr
  have hball : chartClosedBall eV r ⊆ U := by
    rintro _ ⟨y, hy, rfl⟩
    exact hεU (mem_ball_zero_iff.2
      ((mem_closedBall_zero_iff.1 hy).trans_lt (half_lt_self hε)))
  have hB : f '' ball 0 s ∈ 𝓝 (eU.symm 0 : X) := by
    rw [hcenter]
    exact hf.image_mem_nhds.2 (ball_mem_nhds 0 hs)
  obtain ⟨ρ, hρfix, hρK⟩ := exists_compression_of_open_chart hU eU hK hKU hB
  have hρfixV : EqOn ρ id Vᶜ := fun x hx ↦ hρfix (fun hxU ↦ hx (hUV hxU))
  have hρV : ρ '' V = V := image_eq_self_of_eqOn_compl ρ hρfixV
  have hρU : ρ '' U = U := image_eq_self_of_eqOn_compl ρ hρfix
  have hρLV : ρ '' L ⊆ V := hρV ▸ image_mono hLV
  have hcoord : IsCompact ((Subtype.val : V → X) ⁻¹' (ρ '' L)) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage'
      (hL.image ρ.continuous) (by simpa using hρLV)
  obtain ⟨c, hrc, hLc⟩ := (hcoord.image eV.continuous).isBounded.subset_ball_lt r 0
  let d := c + 1
  have hcd : c < d := lt_add_one c
  have hrd : r < d := hrc.trans hcd
  let σ₀ := radialBend (E := E) s r c d hs.le hsr hrd (hsr.trans hrc) hcd
  have hσfix : ∀ y : E, d ≤ ‖y‖ → σ₀ y = y := fun y hy ↦
    radialBend_eq_of_le_norm s r c d hs.le hsr hrd (hsr.trans hrc) hcd hy
  let σ := extendChartHomeomorph hV eV σ₀ d hσfix
  have hσsmall : EqOn σ id (f '' ball 0 s) := by
    rintro x ⟨y, hy, rfl⟩
    rw [extendChartHomeomorph_apply]
    simp only [eV.apply_symm_apply]
    rw [radialBend_eq_of_norm_le s r c d hs.le hsr hrd (hsr.trans hrc) hcd
      (mem_ball_zero_iff.1 hy).le]
    rfl
  have hσimage : ρ '' L ⊆ σ '' U := by
    intro x hx
    let z : V := ⟨x, hρLV hx⟩
    have hz : eV z ∈ closedBall 0 c := ball_subset_closedBall (hLc ⟨z, hx, rfl⟩)
    rw [← radialBend_image_closedBall s r c d hs.le hsr hrd (hsr.trans hrc) hcd] at hz
    obtain ⟨y, hy, he⟩ := hz
    refine ⟨f y, hball ⟨y, hy, rfl⟩, ?_⟩
    change extendChartHomeomorph hV eV σ₀ d hσfix (eV.symm y) = x
    rw [extendChartHomeomorph_apply, eV.apply_symm_apply]
    rw [he, eV.symm_apply_apply]
  refine ⟨(ρ.trans σ).trans ρ.symm, ?_, ?_, ?_⟩
  · intro x hx
    change ρ.symm (σ (ρ x)) = x
    rw [hσsmall (hρK (mem_image_of_mem ρ hx)), id_eq, ρ.symm_apply_apply]
  · intro x hx
    have hσx : σ x = x := extendChartHomeomorph_eq_of_notMem hV eV σ₀ d hσfix
      (fun hxK ↦ hx (chartClosedBall_subset eV d hxK))
    change ρ.symm (σ (ρ x)) = x
    rw [hρfixV hx, id_eq, hσx]
    exact ρ.injective (by simpa using (hρfixV hx).symm)
  · intro x hx
    obtain ⟨z, hz, he⟩ := hσimage (mem_image_of_mem ρ hx)
    obtain ⟨w, hw, rfl⟩ := hρU.symm ▸ hz
    refine ⟨w, hw, ?_⟩
    change ρ.symm (σ (ρ w)) = x
    rw [he, ρ.symm_apply_apply]

/-- Compact engulfing for nested open cells, with the earlier compact set fixed pointwise. -/
theorem exists_engulfing {V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ⊆ V) (eU : U ≃ₜ E) (eV : V ≃ₜ E)
    {K L : Set X} (hK : IsCompact K) (hKU : K ⊆ U) (hL : IsCompact L) (hLV : L ⊆ V) :
    ∃ h : X ≃ₜ X, EqOn h id K ∧ EqOn h id Vᶜ ∧ L ⊆ h '' U := by
  let p : V := ⟨eU.symm 0, hUV (eU.symm 0).property⟩
  let eV' := eV.trans (Homeomorph.subRight (eV p))
  have hp : eV' p = 0 := sub_self _
  have hc : (eU.symm 0 : X) = (eV'.symm 0 : X) := by
    have : eV'.symm 0 = p := eV'.injective (by rw [eV'.apply_symm_apply, hp])
    exact (congrArg Subtype.val this).symm
  exact exists_engulfing_of_center_eq hU hV hUV eU eV' hc hK hKU hL hLV

end TopologyByExample.BrownMonotone
