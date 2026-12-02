/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentCharts
public import Mathlib.Analysis.Real.Cardinality

/-!
# Compact fibre envelopes with clopen origin traces

An earlier insertion chart remains an open chart in every later stage. Thin
rectangles in that chart give compact neighborhoods of an old fibre head.
Choosing the width outside a countable set makes the trace on a closed
countable origin subspace compact and clopen. The rectangles can lie inside
any prescribed open neighborhood of the head.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {X : Type*} [TopologicalSpace X]

/-- The rectangular distance to a compact initial fibre segment in its insertion chart. -/
def fibreGauge (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (p : Attached e) : ℝ :=
  max (max (-(fibreHalfLine t : ℝ) - (planeCoordinate e p).1)
    (planeCoordinate e p).1) |(planeCoordinate e p).2|

/-- The rectangular gauge is continuous. -/
theorem continuous_fibreGauge (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    Continuous (fibreGauge e t) := by unfold fibreGauge; fun_prop

/-- Its closed sublevel sets are precisely the explicit fibre tubes. -/
theorem fibreTube_eq_sublevel (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) :
    fibreTube e t ε = {p | fibreGauge e t p ≤ ε} := by
  ext p
  simp only [fibreTube, mem_preimage, mem_prod, mem_Icc, mem_ofPred_eq, fibreGauge,
    max_le_iff, abs_le]
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h₃⟩
    exact ⟨⟨by linarith, h₂⟩, h₃⟩
  · rintro ⟨⟨h₁, h₂⟩, h₃⟩
    exact ⟨⟨by linarith, h₂⟩, h₃⟩

/-- Tube widths increase their enclosed sets. -/
theorem fibreTube_mono (e : X ≃ₜ Complex.slitPlane) (t : Fibre) {ε δ : ℝ}
    (hεδ : ε ≤ δ) : fibreTube e t ε ⊆ fibreTube e t δ := by
  simp only [fibreTube_eq_sublevel]
  exact fun _ hp ↦ hp.trans hεδ

/-- A strict increase in width places the whole smaller tube in the larger tube's interior. -/
theorem fibreTube_subset_interior (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {ε δ : ℝ} (hεδ : ε < δ) : fibreTube e t ε ⊆ interior (fibreTube e t δ) := by
  intro p hp
  have hlt : fibreGauge e t p < δ := by
    rw [fibreTube_eq_sublevel] at hp
    exact hp.trans_lt hεδ
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset
    ((isOpen_lt (continuous_fibreGauge e t) continuous_const).mem_nhds hlt)
  intro q hq
  rw [fibreTube_eq_sublevel]
  exact le_of_lt (show fibreGauge e t q < δ from hq)

/-- A countable family of forbidden widths cannot exhaust any nonempty real interval. -/
theorem exists_width_avoiding_interval {B : Set ℝ} (hB : B.Countable)
    {a b : ℝ} (hab : a < b) : ∃ ε ∈ Ioo a b, ε ∉ B := by
  have hnot : ¬Ioo a b ⊆ B := by
    intro h
    exact (Cardinal.Real.Ioo_countable_iff.mp (hB.mono h)).not_gt hab
  simpa only [not_subset] using hnot

/-- There is an arbitrarily small positive width avoiding a countable forbidden set. -/
theorem exists_width_avoiding {B : Set ℝ} (hB : B.Countable) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ε ∈ Ioo (0 : ℝ) δ, ε ∉ B := exists_width_avoiding_interval hB hδ

/-- On the right-cap sector, the tube gauge is exactly the horizontal coordinate.
An open strip patch here therefore supplies gates for a whole interval of tube widths. -/
theorem fibreGauge_right_cap (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    (p : ℝ × ℝ) (hp : 0 ≤ p.1) (hpy : |p.2| ≤ p.1) :
    fibreGauge e t ((planeCoordinate e).symm p) = p.1 := by
  have hu : (0 : ℝ) ≤ fibreHalfLine t := (fibreHalfLine t).property
  simp only [fibreGauge, Homeomorph.apply_symm_apply]
  have hinner : max (-(fibreHalfLine t : ℝ) - p.1) p.1 = p.1 :=
    max_eq_right (by linarith)
  rw [hinner, max_eq_left hpy]

variable {Y : Type*} {A : Type*} [TopologicalSpace Y] [T2Space Y] [TopologicalSpace A] [Countable A]

omit [T2Space Y] in
/-- The image of an insertion-chart tube remains a compact neighborhood of its head. -/
theorem transported_fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j) {ε : ℝ} (hε : 0 < ε) :
    IsCompact (j '' fibreTube e t ε) ∧
      (j ∘ fibre e) '' Iic t ⊆ interior (j '' fibreTube e t ε) := by
  refine ⟨(isCompact_fibreTube e t ε).image hj.continuous, ?_⟩
  rw [image_comp]
  exact (image_mono (fibre_initial_subset_interior_tube e t hε)).trans
    (hj.isOpenMap.image_interior_subset _)

/-- An old fibre head has arbitrarily small tame compact envelopes whose origin traces are
compact and clopen. The proof uses its retained insertion chart, not ambient straightening. -/
theorem exists_originEnvelope (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ j '' fibreTube e t ε ⊆ U ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  let B := fibreGauge e t '' (j ⁻¹' range o)
  have hB : B.Countable := ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, hεB⟩ := exists_width_avoiding hB hδ
  have hcompact : IsCompact (j '' fibreTube e t ε) :=
    (isCompact_fibreTube e t ε).image hj.continuous
  have hsub : j '' fibreTube e t ε ⊆ U := by
    rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hε.2.le
  have htrace : o ⁻¹' (j '' fibreTube e t ε) =
      o ⁻¹' (j '' {p | fibreGauge e t p < ε}) := by
    ext a
    constructor
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      have hle : fibreGauge e t p ≤ ε := by rwa [fibreTube_eq_sublevel] at hp
      apply hle.lt_of_ne
      intro heq
      apply hεB
      exact ⟨p, ⟨a, hpa.symm⟩, heq⟩
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      rw [fibreTube_eq_sublevel]
      exact le_of_lt (show fibreGauge e t p < ε from hp)
  refine ⟨ε, hε.1, hsub, ⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
    ho.isCompact_preimage hcompact⟩
  rw [htrace]
  exact (hj.isOpenMap _ (isOpen_lt (continuous_fibreGauge e t) continuous_const)).preimage
    ho.continuous

/-- The envelope trace can refine any prescribed open origin neighborhood when the compact
head meets the origin subspace only at its own endpoint. -/
theorem exists_originEnvelope_refining (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o) (a : A)
    (hzero : o a = j (fibre e fibreZero))
    (hunique : ∀ s ∈ Iic t, ∀ b, j (fibre e s) = o b → b = a)
    {C : Set A} (hC : IsOpen C) (haC : a ∈ C)
    {U : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ j '' fibreTube e t ε ⊆ U ∧
      a ∈ o ⁻¹' (j '' fibreTube e t ε) ∧
      o ⁻¹' (j '' fibreTube e t ε) ⊆ C ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) := by
  let W := U ∩ (o '' Cᶜ)ᶜ
  have hW : IsOpen W := hU.inter (ho.isClosedMap _ hC.isClosed_compl).isOpen_compl
  have hheadW : (j ∘ fibre e) '' Iic t ⊆ W := by
    rintro _ ⟨s, hs, rfl⟩
    refine ⟨hhead ⟨s, hs, rfl⟩, ?_⟩
    rintro ⟨b, hb, hbs⟩
    exact hb ((hunique s hs b hbs.symm) ▸ haC)
  obtain ⟨ε, hε, hsub, hclopen, hcompact⟩ :=
    exists_originEnvelope e t hj ho hW hheadW
  refine ⟨ε, hε, hsub.trans inter_subset_left, ?_, ?_, hclopen, hcompact⟩
  · rw [mem_preimage, hzero]
    apply interior_subset
    apply (transported_fibreTube e t hj hε).2
    exact ⟨fibreZero, (show (0 : ℝ) ≤ t from t.property.1), rfl⟩
  · intro b hb
    by_contra hbC
    exact (hsub hb).2 ⟨b, hbC, rfl⟩

omit [T2Space Y] [Countable A] in
/-- A tube whose boundary misses the closed origin subspace can be slightly enlarged without
changing its origin trace. This gives room for motions supported around the smaller tube. -/
theorem exists_larger_width_same_trace (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o) {ε δ : ℝ} (hεδ : ε < δ)
    (havoid : ε ∉ fibreGauge e t '' (j ⁻¹' range o)) :
    ∃ ε' : ℝ, ε < ε' ∧ ε' < δ ∧
      o ⁻¹' (j '' fibreTube e t ε) = o ⁻¹' (j '' fibreTube e t ε') := by
  let K := fibreTube e t δ ∩ j ⁻¹' range o
  have hK : IsCompact K :=
    (isCompact_fibreTube e t δ).inter_right (ho.isClosed_range.preimage hj.continuous)
  let B := fibreGauge e t '' K
  have hB : IsCompact B := hK.image (continuous_fibreGauge e t)
  have hεB : ε ∉ B := by
    rintro ⟨p, hp, heq⟩
    exact havoid ⟨p, hp.2, heq⟩
  obtain ⟨η, hη, hηB⟩ := Metric.mem_nhds_iff.mp (hB.isClosed.isOpen_compl.mem_nhds hεB)
  let r := min ((δ - ε) / 2) (η / 2)
  have hr : 0 < r := lt_min (half_pos (sub_pos.mpr hεδ)) (half_pos hη)
  have hrδ : r < δ - ε := (min_le_left _ _).trans_lt (half_lt_self (sub_pos.mpr hεδ))
  have hrη : r < η := (min_le_right _ _).trans_lt (half_lt_self hη)
  have hsmall : ε + r < δ := by linarith
  refine ⟨ε + r, by linarith, hsmall, ?_⟩
  ext a
  constructor
  · rintro ⟨p, hp, hpa⟩
    refine ⟨p, ?_, hpa⟩
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans (le_add_of_nonneg_right hr.le)
  · rintro ⟨p, hp, hpa⟩
    refine ⟨p, ?_, hpa⟩
    rw [fibreTube_eq_sublevel] at hp ⊢
    by_contra hle
    have hlt : ε < fibreGauge e t p := lt_of_not_ge hle
    have hpK : p ∈ K := by
      refine ⟨?_, ⟨a, hpa.symm⟩⟩
      rw [fibreTube_eq_sublevel]
      exact hp.trans hsmall.le
    apply hηB ?_ ⟨p, hpK, rfl⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (sub_pos.mpr hlt)]
    linarith [show fibreGauge e t p ≤ ε + r from hp]

end TopologyByExample.PrueferAttachment
