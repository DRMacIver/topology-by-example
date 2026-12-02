/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentEnvelope

/-!
# Strip gates on compact fibre envelopes

Every dense open strip meets the right cap of a retained insertion chart in an
open rectangle. A width avoiding the countable set of origin gauge values gives
a compact envelope with clopen origin trace and an actual rectangular gate in
the strip. In these coordinates the envelope occupies exactly the portion to
the left of its vertical gate edge.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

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
