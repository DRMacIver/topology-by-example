/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAttachmentNativeControl
public import TopologyByExample.Theorems.PrueferAttachmentOrigins
public import TopologyByExample.Spaces.PrueferCorridorSelected

/-!
# Whole-envelope convergence in the actual native completion

The selected placement's uniform coordinate convergence transfers to entire
old envelopes in the completed topology. This includes all points of their
compact origin traces and all prescribed compact heads of the selected fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- Uniform slit-coordinate control gives uniform whole-envelope containment in every
neighborhood of the actual inserted origin. -/
theorem nativeSlit_envelopes_shrink (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (E : ℕ → Set (old a.val))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hshrink : ∀ W ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
      relativeMap c '' movedNativeCoordinates a H (E n) ⊆ W)
    {W : Set (nativeSlitData a hs H hπ c hcont hc hzero).Space}
    (hW : W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' E n ⊆ W := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let f : (ℝ × ℝ) → D.Space := fun p ↦ D.coordinate.symm (e.symm p).val
  have hf : Continuous f := D.coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)
  have hf0 : f (0, 1) = D.fibre fibreZero := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
    change (e.symm (0, 1)).val = (chartRay e fibreZero).val
    rw [chartRay, verticalRay_zero]
  have hpre : f ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply hf.continuousAt.preimage_mem_nhds
    rwa [hf0]
  filter_upwards [hshrink _ hpre] with n hn
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨u, hu⟩ := hinto n (mem_image_of_mem H hy)
  have huB : nativeStripChart a u ∈ movedNativeCoordinates a H (E n) :=
    ⟨u, ⟨y, hy, hu.symm⟩, rfl⟩
  have hmem := hn (mem_image_of_mem (relativeMap c) huB)
  have he : (e.symm (nativeStripChart a u)).val = y := by
    rw [nativeJoinedChart_symm_val, Homeomorph.symm_apply_apply, hu, H.symm_apply_apply]
  have heq : f (relativeMap c (nativeStripChart a u)) = D.old y := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
    change (e.symm (relativeMap c (nativeStripChart a u))).val =
      RelativeOpenEmbedding.extend (chartSlit e c) y
    rw [← he, RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Homeomorph.apply_symm_apply]
  exact heq ▸ hmem

/-- The selected compact origin traces are exactly the origins in the joined plane.
This uses the actual supported motion, which fixes every unselected origin. -/
theorem joined_origin_trace {A : Type*} (o : A → old a.val)
    (H : old a.val ≃ₜ old a.val) (E : ℕ → Set (old a.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld a))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hfixed : ∀ b, (∀ n, o b ∉ E n) → H (o b) = o b) :
    range o ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, range o ∩ E n := by
  ext y
  constructor
  · rintro ⟨⟨b, rfl⟩, hb⟩
    by_contra hn
    have hnot : ∀ n, o b ∉ E n := fun n h ↦
      hn (mem_iUnion.mpr ⟨n, ⟨mem_range_self b, h⟩⟩)
    exact horigin b (by simpa only [mem_preimage, hfixed b hnot] using hb)
  · intro hy
    obtain ⟨n, ho, hn⟩ := mem_iUnion.mp hy
    exact ⟨ho, hinto n (mem_image_of_mem H hn)⟩

end TopologyByExample.GoodManifold
