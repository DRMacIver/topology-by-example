/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Spaces whose square is KC

The diagonal detects when compact subspaces are closed and Hausdorff. In the other
direction, each compact subset of a power lies in a closed Hausdorff subspace, the
product of its coordinate projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space has KC square if every compact subset of its square is closed. -/
class KCSquare (X : Type*) [TopologicalSpace X] : Prop where
  /-- Compact sets in the product are closed. -/
  kc : KCSpace (X × X)

/-- Having KC square is invariant under homeomorphism. -/
theorem Homeomorph.kcSquare_iff (e : X ≃ₜ Y) : KCSquare X ↔ KCSquare Y :=
  ⟨fun h ↦ ⟨(Homeomorph.kcSpace_iff (e.prodCongr e)).mp h.kc⟩,
   fun h ↦ ⟨(Homeomorph.kcSpace_iff (e.prodCongr e)).mpr h.kc⟩⟩

/-- Hausdorff spaces have KC square. -/
theorem kcSquare_of_t2Space [T2Space X] : KCSquare X :=
  ⟨kcSpace_of_t2Space (X := X × X)⟩

/-- Every space with KC square is KC, by pulling compact diagonals back to the space. -/
theorem kcSpace_of_kcSquare [h : KCSquare X] : KCSpace X where
  isClosed_of_isCompact s hs := by
    have hd : Continuous (Function.diag : X → X × X) := continuous_id.prodMk continuous_id
    have hc := KCSpace.isClosed_of_isCompact (self := h.kc) _ (hs.image hd)
    simpa only [preimage_image_eq _ Function.diag_injective] using hc.preimage hd

/-- A compact space with KC square is Hausdorff. -/
theorem t2Space_of_compactSpace_of_kcSquare [CompactSpace X] [h : KCSquare X] :
    T2Space X := by
  rw [t2_iff_isClosed_diagonal, ← range_diag]
  exact KCSpace.isClosed_of_isCompact (self := h.kc) _
    (isCompact_range (continuous_id.prodMk continuous_id))

private theorem closed_of_compact_in_hausdorff [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) {s : Set X} (hs : IsCompact s) (h : s ⊆ range f) :
    IsClosed s := by
  apply (hf.isClosed_iff_preimage_isClosed h).mpr
  apply IsCompact.isClosed
  rwa [hf.isEmbedding.isCompact_iff, image_preimage_eq_of_subset h]

/-- Having KC square is equivalent to every compact subspace being closed and Hausdorff. -/
theorem kcSquare_iff : KCSquare X ↔ ∀ s : Set X, IsCompact s → IsClosed s ∧ T2Space s := by
  constructor
  · intro h s hs
    have hc := (kcSpace_of_kcSquare (X := X)).isClosed_of_isCompact s hs
    refine ⟨hc, ?_⟩
    have := isCompact_iff_compactSpace.mp hs
    refine @t2Space_of_compactSpace_of_kcSquare s _ _ ?_
    have he := hc.isClosedEmbedding_subtypeVal.prodMap hc.isClosedEmbedding_subtypeVal
    refine ⟨⟨fun t ht ↦ he.isClosed_iff_image_isClosed.mpr ?_⟩⟩
    exact KCSpace.isClosed_of_isCompact (self := h.kc) _ (ht.image he.continuous)
  · intro h
    refine ⟨⟨fun s hs ↦ ?_⟩⟩
    obtain ⟨h₁, ht₁⟩ := h _ (hs.image continuous_fst)
    obtain ⟨h₂, ht₂⟩ := h _ (hs.image continuous_snd)
    apply closed_of_compact_in_hausdorff
      (h₁.isClosedEmbedding_subtypeVal.prodMap h₂.isClosedEmbedding_subtypeVal) hs
    exact fun p hp ↦ ⟨(⟨p.1, mem_image_of_mem _ hp⟩, ⟨p.2, mem_image_of_mem _ hp⟩), rfl⟩

/-- Finite subspaces of a T₁ space are closed and discrete, so an anticompact T₁ space
has KC square. -/
theorem kcSquare_of_t1Space_of_anticompactSpace [T1Space X] [AnticompactSpace X] :
    KCSquare X := by
  apply kcSquare_iff.mpr
  intro s hs
  have hf := AnticompactSpace.finite_of_isCompact s hs
  have := hf.to_subtype
  exact ⟨hf.isClosed, inferInstance⟩

/-- All powers of a space with KC square are KC. -/
theorem kcSpace_pow_of_kcSquare (ι : Type*) (h : KCSquare X) : KCSpace (ι → X) where
  isClosed_of_isCompact s hs := by
    let K (i : ι) := (fun p : ι → X ↦ p i) '' s
    have hK (i : ι) : IsClosed (K i) ∧ T2Space (K i) :=
      kcSquare_iff.mp h _ (hs.image (continuous_apply i))
    have (i : ι) : T2Space (K i) := (hK i).2
    have he : IsClosedEmbedding (Pi.map (fun i : ι ↦ (Subtype.val : K i → X))) :=
      .piMap fun i ↦ (hK i).1.isClosedEmbedding_subtypeVal
    apply closed_of_compact_in_hausdorff he hs
    exact fun p hp ↦ ⟨fun i ↦ ⟨p i, mem_image_of_mem _ hp⟩, rfl⟩

end TopologyByExample
