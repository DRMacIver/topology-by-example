/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAttachmentNativeTail

/-!
# The controls produced by one actual fibre attachment

The explicit native slit completion retains the original strip, supplies a
standard chart around the newly inserted fibre, and preserves the continuous
blowdown. Uniformly convergent compact origin pieces preserve closed origins;
a closed forbidden set outside the joined plane stays closed as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The new-stage controls supplied by the concrete one-fibre completion.
Its coordinate homeomorphism supplies a plane chart whenever the old stage has one. -/
structure AttachmentControl (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (O F : Set (old a.val)) (D : SlitCompletion.Data (old a.val) Fibre) : Prop where
  /-- The original strip remains open with its original topology. -/
  stripEmbedding : IsOpenEmbedding (D.old ∘ nativeStripInOld a)
  /-- The original strip is dense in the completed stage. -/
  stripDense : DenseRange (D.old ∘ nativeStripInOld a)
  /-- The new fibre has a retained standard insertion chart. -/
  fibreChart : ∃ j : Attached planeSlit → D.Space, IsOpenEmbedding j ∧
    ∀ r : Fibre, j (fibre planeSlit r) = D.fibre r
  /-- The literal blowdown is constant at the new cut on the inserted fibre. -/
  blowdownContinuous : Continuous (show D.Space → LongRay × Ioc (0 : ℝ) 1 from
    Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a))
  /-- The old origins together with the new origin form a closed set. -/
  originsClosed : IsClosed (insert (D.fibre fibreZero) (D.old '' O))
  /-- The forbidden origins remain closed and therefore can be avoided near the new origin. -/
  forbiddenClosed : IsClosed (D.old '' F)
  /-- The prescribed original central vertical line approaches the new origin. -/
  verticalLimit : Tendsto (D.old ∘ nativeCentralLine a) atTop (𝓝 (D.fibre fibreZero))

variable (a : PositiveIndex) [TopologicalSpace (old a.val)] [T2Space (old a.val)]

/-- All stage controls follow for the actual native completion from the proved motion-end
and compact-origin controls. The conclusion concerns the explicitly defined native completion. -/
theorem nativeSlit_control (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)))
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {O F : Set (old a.val)} (hO : IsClosed O) (hF : IsClosed F)
    (hFU : F ⊆ (H ⁻¹' range (nativeStripInOld a))ᶜ)
    (C : ℕ → Set (old a.val)) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' C n ⊆ W) :
    AttachmentControl a O F (nativeSlitData a hs H hπ c hcont hc hzero) := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let hU := hs.isOpen_range.preimage H.continuous
  let hfix := nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero
  refine ⟨D.isOpenEmbedding_old.comp hs, ?_, ?_,
    continuous_nativeSlit_blowdown a hs H hπ c hcont hc hzero hend, ?_, ?_, ?_⟩
  · exact (denseRange_placed_old hU e c hcont hc hzero hfix).comp hdense
      D.isOpenEmbedding_old.continuous
  · let j : Attached planeSlit → D.Space :=
      fun p ↦ D.coordinate.symm (e.symm (verticalRayChart p)).val
    refine ⟨j, D.coordinate.symm.isOpenEmbedding.comp
      (hU.isOpenEmbedding_subtypeVal.comp
        (e.symm.isOpenEmbedding.comp verticalRayChart.isOpenEmbedding)), ?_⟩
    intro r
    apply D.coordinate.injective
    simp only [j, Homeomorph.apply_symm_apply, verticalRayChart_fibre]
    rfl
  · exact isClosed_placed_origins hU e c hcont hc hzero hfix hO C hC htrace htail
  · apply isClosed_old_image_of_fixed D hF
    intro y hy
    exact RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) (hFU hy)
  · exact nativeSlit_central_tendsto a hs H hπ c hcont hc hzero hcentral
      (tendsto_height_of_nativeHeight nativeHeight.tendsto_atTop)

end TopologyByExample.GoodManifold
