/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Sphere.Hemisphere
public import TopologyByExample.Theorems.PL.Sphere.Cover

/-!
# The unit sphere as a double cone

The upper hemisphere and its reflection in the equator cover the
product sphere. A homeomorphism between the base of a double cone
and the equatorial sphere extends over both hemispheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Metric Set Function Topology

variable {E : Type*} [NormedAddCommGroup E]

namespace UpperHemisphere

/-- The inclusion of the upper hemisphere. -/
def upper (p : UpperHemisphere E) : sphere (0 : E × ℝ) 1 :=
  ⟨p.val, by
    rw [mem_sphere_zero_iff_norm, Prod.norm_def, Real.norm_eq_abs, abs_of_nonneg p.property.2]
    exact p.property.1⟩

/-- Reflection of the upper hemisphere into the lower half of the sphere. -/
def lower (p : UpperHemisphere E) : sphere (0 : E × ℝ) 1 :=
  ⟨(p.val.1, -p.val.2), by
    rw [mem_sphere_zero_iff_norm, Prod.norm_def, Real.norm_eq_abs, abs_neg,
      abs_of_nonneg p.property.2]
    exact p.property.1⟩

private theorem cover (p : sphere (0 : E × ℝ) 1) :
    p ∈ range upper ∨ p ∈ range lower := by
  have h := norm_eq_of_mem_sphere p
  rw [Prod.norm_def, Real.norm_eq_abs] at h
  rcases le_total 0 p.val.2 with hp | hp
  · rw [abs_of_nonneg hp] at h
    exact Or.inl ⟨⟨p.val, h, hp⟩, rfl⟩
  · rw [abs_of_nonpos hp] at h
    exact Or.inr ⟨⟨(p.val.1, -p.val.2), h, neg_nonneg.mpr hp⟩,
      Subtype.ext (Prod.ext rfl (neg_neg _))⟩

private theorem overlap (p q : UpperHemisphere E) :
    upper p = lower q ↔ ∃ b, equator b = p ∧ equator b = q := by
  constructor
  · intro h
    have hx : p.val.1 = q.val.1 := congrArg (fun z ↦ z.val.1) h
    have hz : p.val.2 = -q.val.2 := congrArg (fun z ↦ z.val.2) h
    have hp := le_antisymm (hz.trans_le (neg_nonpos.mpr q.property.2)) p.property.2
    have hq := neg_eq_zero.mp (hz.symm.trans hp)
    have hr := p.property.1
    rw [hp, max_eq_left (norm_nonneg _)] at hr
    exact ⟨⟨p.val.1, mem_sphere_zero_iff_norm.mpr hr⟩, Subtype.ext (Prod.ext rfl hp.symm),
      Subtype.ext (Prod.ext hx hq.symm)⟩
  · rintro ⟨b, rfl, rfl⟩
    exact Subtype.ext (Prod.ext rfl (neg_zero.symm))

/-- The sphere of a product with the real line is a double cone on its equator. -/
theorem doubleCone [NormedSpace ℝ E] [CompactSpace (sphere (0 : E) 1)] :
    DoubleCone (equator : sphere (0 : E) 1 → UpperHemisphere E) equator upper lower := by
  have hc : Continuous (equator : sphere (0 : E) 1 → UpperHemisphere E) :=
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have hi : Injective (equator : sphere (0 : E) 1 → UpperHemisphere E) :=
    fun _ _ h ↦ Subtype.ext (congrArg (fun z ↦ z.val.1) h)
  have he := (hc.isClosedEmbedding hi).isEmbedding
  refine ⟨he, he, isCone, isCone, continuous_subtypeVal.subtype_mk _,
    (continuous_subtypeVal.fst.prodMk continuous_subtypeVal.snd.neg).subtype_mk _,
    fun _ _ h ↦ Subtype.ext (congrArg (fun z : sphere (0 : E × ℝ) 1 ↦ z.val) h),
    ?_, cover, overlap⟩
  intro p q h
  exact Subtype.ext (Prod.ext (congrArg (fun z ↦ z.val.1) h)
    (neg_injective (congrArg (fun z ↦ z.val.2) h)))

end UpperHemisphere

/-- A spherical base identifies a double cone with the unit sphere one
dimension up, carrying the specified base onto the equator. -/
theorem DoubleCone.sphere [NormedSpace ℝ E] {B C D X : Type*}
    [TopologicalSpace B] [TopologicalSpace C] [TopologicalSpace D] [TopologicalSpace X]
    [CompactSpace B] [CompactSpace C] [CompactSpace D] [T2Space C] [T2Space D] [T2Space X]
    {i : B → C} {j : B → D} {f : C → X} {g : D → X}
    (h : DoubleCone i j f g) (e : B ≃ₜ Metric.sphere (0 : E) 1) :
    ∃ k : X ≃ₜ Metric.sphere (0 : E × ℝ) 1,
      ∀ b, (k (f (i b))).val = ((e b).val, 0) := by
  let := e.compactSpace
  obtain ⟨k, hk⟩ := h.extend UpperHemisphere.doubleCone e
  exact ⟨k, fun b ↦ congrArg Subtype.val (hk b)⟩

end TopologyByExample.PL
