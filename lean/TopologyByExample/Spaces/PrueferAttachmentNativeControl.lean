/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAttachmentNative

/-!
# Blowdown and central-line control for native attachment

The actual native chart completes the old stage by one half-open fibre. Compact
supported motions preserve the missing end, so the literal blowdown extends
continuously over that fibre. A motion fixed on the central vertical line
retains the prescribed incoming approach to the new origin.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- The missing upper endpoint at any positive attachment stage. -/
def nativeEnd : LongRay × Ioc (0 : ℝ) 1 :=
  (cut a.val, ⟨1, zero_lt_one, le_rfl⟩)

omit [TopologicalSpace (old a.val)] in
/-- The new fibre's collapsed value is absent from the entire old stage. -/
theorem nativeEnd_not_mem_range :
    nativeEnd a ∉ range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    exact (ne_of_lt hp) (strictMono_cut.injective hc)

omit [TopologicalSpace (old a.val)] in
/-- Original native coordinates converge to the prescribed missing endpoint. -/
theorem nativeStripChart_end :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown (nativeStripInOld a ((nativeStripChart a).symm p)).val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  apply blowdown_tendsto_of_native_limits (q := nativeCut a)
  · simpa only [Homeomorph.apply_symm_apply, nativeLongitude_cut] using
      (tendsto_fst : Tendsto (Prod.fst : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 0))
  · simpa only [Homeomorph.apply_symm_apply] using
      (tendsto_snd : Tendsto (Prod.snd : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) atTop)

/-- The joined native chart approaches the same endpoint when the motion is supported on
compact sets in regions shrinking to that endpoint. -/
theorem nativeJoinedChart_end (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (K V : ℕ → Set (old a.val)) (hK : ∀ n, IsCompact (K n))
    (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ W ∈ 𝓝 (nativeEnd a), ∀ᶠ n : ℕ in atTop,
      V n ⊆ (fun p : old a.val ↦ blowdown p.val) ⁻¹' W)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n) :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown ((nativeJoinedChart a hs H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  let u := fun p : ℝ × ℝ ↦ H.symm (nativeStripInOld a ((nativeStripChart a).symm p))
  have h := (tendsto_motion_end_iff hπ (nativeEnd_not_mem_range a) hK hKV hshrink H
    hfix hpres (u := u)).mp (by
      simpa only [u, Function.comp_def, Homeomorph.apply_symm_apply] using nativeStripChart_end a)
  simpa only [u, Function.comp_def, nativeJoinedChart_symm_val] using h

/-- The concrete one-fibre completion built in the actual old-stage native coordinates. -/
def nativeSlitData (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : SlitCompletion.Data (old a.val) Fibre :=
  placedData (hs.isOpen_range.preimage H.continuous) (nativeJoinedChart a hs.isEmbedding H)
    c hcont hc hzero (nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero)

/-- The literal old blowdown extends by the new ordinal cut on the whole inserted fibre. -/
theorem continuous_nativeSlit_blowdown (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a))) :
    Continuous (show (nativeSlitData a hs H hπ c hcont hc hzero).Space →
      LongRay × Ioc (0 : ℝ) 1 from Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a)) :=
  continuous_placed_blowdown _ _ c hcont hc hzero _ _ _ hπ hend

/-- The original central vertical line has exactly longitude zero in the joined chart
when the supported motion fixes it. -/
theorem nativeJoinedChart_central (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    (r : Ioo (0 : ℝ) 1) :
    ((nativeJoinedChart a hs H).symm (0, nativeHeight r) : old a.val) = nativeCentralLine a r := by
  rw [nativeJoinedChart_symm_val]
  have he : (nativeStripChart a).symm (0, nativeHeight r) = (nativeCut a, r) := by
    apply (nativeStripChart a).injective
    simp [nativeStripChart]
  rw [he]
  exact H.symm_apply_eq.mpr (hcentral r).symm

/-- Every prescribed approach up the original central vertical line tends to the new
origin in the completed topology. -/
theorem nativeSlit_central_tendsto (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {A : Type*} {l : Filter A} {r : A → Ioo (0 : ℝ) 1}
    (hr : Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1)) :
    Tendsto (fun i ↦ (nativeSlitData a hs H hπ c hcont hc hzero).old (nativeCentralLine a (r i)))
      l (𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre PrueferAttachment.fibreZero)) := by
  apply SlitCompletion.Data.tendsto_old
  change Tendsto (fun i ↦ RelativeOpenEmbedding.extend
    (chartSlit (nativeJoinedChart a hs.isEmbedding H) c) (nativeCentralLine a (r i))) l
    (𝓝 (chartRay (nativeJoinedChart a hs.isEmbedding H) PrueferAttachment.fibreZero).val)
  have ht := (continuous_subtypeVal.comp
    (nativeJoinedChart a hs.isEmbedding H).symm.continuous).continuousAt.tendsto.comp
      ((relativeMap_central_tendsto c ((hzero 0).mpr rfl)).comp (tendsto_nativeHeight hr))
  convert ht using 1
  · funext i
    rw [← nativeJoinedChart_central a hs.isEmbedding H hcentral (r i),
      RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Function.comp_def, Homeomorph.apply_symm_apply]
  · simp only [chartRay, verticalRay_zero, Function.comp_apply]

end TopologyByExample.GoodManifold
