/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAttachmentStage

/-!
# A fibre attachment with no selected old fibres

At a successor stage the native strip itself is the insertion plane. The
identity motion and the coefficient given by absolute longitude construct the
slit completion. All old origins remain closed, so the new origin can avoid
them while retaining the continuous blowdown and central incoming line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The actual empty-selection attachment at any positive cut, in particular at a
successor stage. No motion or ambient extension is supplied as a hypothesis. -/
theorem exists_unselected_attachment (a : PositiveIndex)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    {O : Set (old a.val)} (hO : IsClosed O)
    (hOM : O ⊆ (range (nativeStripInOld a))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre, AttachmentControl a O O D := by
  let H := Homeomorph.refl (old a.val)
  let c := fun x : ℝ ↦ |x|
  have hcont : Continuous c := continuous_abs
  have hc : ∀ x, 0 ≤ c x := abs_nonneg
  have hzero : ∀ x, c x = 0 ↔ x = 0 := fun _ ↦ abs_eq_zero
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  have hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
    simpa only [nativeJoinedChart_symm_val, H, Homeomorph.refl_symm,
      Homeomorph.refl_apply, id_eq] using nativeStripChart_end a
  refine ⟨D, nativeSlit_control a hs hdense H hπ c hcont hc hzero hend
    (fun _ ↦ rfl) hO hO hOM (fun _ ↦ ∅) (fun _ ↦ isCompact_empty) ?_ ?_⟩
  · simp only [H, Homeomorph.refl_apply, preimage_id_eq, iUnion_empty]
    exact disjoint_iff_inter_eq_empty.mp (disjoint_left.mpr fun y hy hyM ↦ hOM hy hyM)
  · intro W _
    exact Eventually.of_forall fun _ ↦ by simp

end TopologyByExample.GoodManifold
