/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentBlowdown
public import TopologyByExample.Spaces.PrueferCorridorPlacement

/-!
# The slit attachment in native old-stage coordinates

The joined plane carries the original strip coordinates transported by the
supported motion. At every point outside that plane its longitude tends to an
earlier ordinal cut and its height tends to infinity. The relative slit map
therefore equals the identity near the ambient boundary. The same coordinates
retain the central incoming line and the continuous blowdown at the missing end.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- The native strip chart on the actual range of the original strip parametrization. -/
def nativeRangeChart (hs : IsEmbedding (nativeStripInOld a)) :
    range (nativeStripInOld a) ≃ₜ (ℝ × ℝ) :=
  hs.toHomeomorph.symm.trans (nativeStripChart a)

/-- The joined-plane chart retains native longitude and height via the ambient motion. -/
def nativeJoinedChart (hs : IsEmbedding (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val) :
    (H ⁻¹' range (nativeStripInOld a)) ≃ₜ (ℝ × ℝ) :=
  pullbackPlaneCoordinate H (nativeRangeChart a hs)

/-- Inverting the joined chart first uses the original strip, then undoes the motion. -/
theorem nativeJoinedChart_symm_val (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val) (p : ℝ × ℝ) :
    ((nativeJoinedChart a hs H).symm p : old a.val) =
      H.symm (nativeStripInOld a ((nativeStripChart a).symm p)) := by
  apply H.injective
  rw [H.apply_symm_apply]
  exact congrArg Subtype.val
    ((H.isEmbedding.homeomorphOfSubsetRange (fun y _ ↦ H.surjective y)).apply_symm_apply
      (hs.toHomeomorph ((nativeStripChart a).symm p)))

omit [TopologicalSpace (old a.val)] in
/-- Every point missing from the native strip is on an earlier fibre. -/
theorem exists_earlier_fibre_of_not_mem_native {y : old a.val}
    (hy : y ∉ range (nativeStripInOld a)) :
    ∃ b : PositiveIndex, ∃ t : Fibre, b.val < a.val ∧ y.val = fibrePoint b t := by
  obtain ⟨p, hp⟩ := y
  cases p with
  | inl p =>
    exact (hy ⟨(⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩).elim
  | inr p => exact ⟨p.1, p.2, hp, rfl⟩

/-- Approaching a boundary point of the joined plane gives a negative native longitude
limit and native height tending to infinity. -/
theorem nativeJoinedChart_boundary_limits (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    {y : old a.val} (hy : y ∉ H ⁻¹' range (nativeStripInOld a)) :
    ∃ x : ℝ, x < 0 ∧
      Tendsto (fun p : H ⁻¹' range (nativeStripInOld a) ↦
        (nativeJoinedChart a hs H p).1) (comap Subtype.val (𝓝 y)) (𝓝 x) ∧
      Tendsto (fun p : H ⁻¹' range (nativeStripInOld a) ↦
        (nativeJoinedChart a hs H p).2) (comap Subtype.val (𝓝 y)) atTop := by
  obtain ⟨b, t, hba, hyb⟩ := exists_earlier_fibre_of_not_mem_native a hy
  let q : NativeHorizontal a := ⟨cut b.val,
    by simpa only [cut_zero] using strictMono_cut b.property,
    strictMono_cut (hba.trans (lt_next a.val))⟩
  let u := fun p : H ⁻¹' range (nativeStripInOld a) ↦
    (nativeStripChart a).symm (nativeJoinedChart a hs H p)
  have hu : ∀ p, nativeStripInOld a (u p) = H p.val := by
    intro p
    have h := nativeJoinedChart_symm_val a hs H (nativeJoinedChart a hs H p)
    simpa only [u, Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply] using
      (congrArg H h).symm
  have hlim : Tendsto (fun p ↦ blowdown (nativeStripInOld a (u p)).val)
      (comap Subtype.val (𝓝 y))
      (𝓝 (q.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) := by
    have h := ((hπ.comp H.continuous).continuousAt.tendsto).comp
      (tendsto_comap : Tendsto (Subtype.val : H ⁻¹' range (nativeStripInOld a) → old a.val)
        (comap Subtype.val (𝓝 y)) (𝓝 y))
    simpa only [Function.comp_def, hu, hyb, blowdown, fibrePoint] using h
  have hcoords := native_limits_of_blowdown hlim
  refine ⟨nativeLongitude a q, (nativeLongitude_neg_iff a q).mpr (strictMono_cut hba), ?_, ?_⟩
  · simpa only [u, Homeomorph.apply_symm_apply] using hcoords.1
  · simpa only [u, Homeomorph.apply_symm_apply] using hcoords.2

/-- The native joined chart supplies the actual boundary identity; there is no assumed
ambient extension of an arbitrary planar chart. -/
theorem nativeJoinedChart_boundaryIdentity (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) :
    RelativeOpenEmbedding.BoundaryIdentity (chartSlit (nativeJoinedChart a hs H) c) := by
  apply chartSlit_boundaryIdentity_of_limits _ c hcont
  intro y hy
  obtain ⟨x, hx, hxlim, hylim⟩ := nativeJoinedChart_boundary_limits a hs H hπ hy
  exact ⟨x, lt_of_le_of_ne (hc x) (fun h ↦ (ne_of_lt hx) ((hzero x).mp h.symm)),
    hxlim, hylim⟩

end TopologyByExample.GoodManifold
