/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Projection
public import TopologyByExample.Forcing.Boolean.Total.Reading
public import TopologyByExample.Forcing.Boolean.Factorization.Join

/-!
# The named and Boolean presentations have the same two generics

Restricting a generic on the original iteration to total pairs is invertible.
After joining generics the retained pairs have exactly the original prefix
filter and the total labels read by the original second filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {G H K : Set ZFSet.{u}} {s p σ : ZFSet.{u}}

theorem mem_total_preimage :
    s ∈ D.totalEmbedding.preimage K ↔ s ∈ D.booleanStage.total.P ∧ s ∈ K := by
  change s ∈ D.booleanStage.total.P ∧ apply D.totalEmbedding.fn s ∈ K ↔ _
  exact and_congr_right fun hs ↦ by rw [D.totalEmbedding_apply hs]

theorem total_preimage_first (K : Set ZFSet.{u}) :
    D.booleanStage.first.preimage (D.totalEmbedding.preimage K) =
      (twoStepFstEmbedding M P D).preimage K := by
  rw [← preimage_comp, D.totalEmbedding_first]

theorem projection_preimage_total (hK : IsGeneric (twoStepPoset M P D) K) :
    D.totalProjection.preimage (D.totalEmbedding.preimage K) = K := by
  ext s
  change (s ∈ (twoStepPoset M P D).P ∧
    apply D.totalProjection.fn s ∈ D.totalEmbedding.preimage K) ↔ _
  rw [D.mem_total_preimage]
  constructor
  · rintro ⟨hs, -, hv⟩
    exact hK.upward hv hs (D.totalGraph_equivalent hs).1
  · intro hs
    have ht := D.totalProjection.apply_mem_P (hK.subset hs)
    exact ⟨hK.subset hs, ht, hK.upward hs (D.total_mem ht)
      (D.totalGraph_equivalent (hK.subset hs)).2⟩

theorem total_preimage_projection (hH : IsGeneric D.booleanStage.total H) :
    D.totalEmbedding.preimage (D.totalProjection.preimage H) = H := by
  rw [← preimage_comp, D.totalProjection_comp]
  ext s
  change s ∈ D.booleanStage.total.P ∧ apply _ s ∈ H ↔ s ∈ H
  exact ⟨fun ⟨hs, h⟩ ↦ by rwa [id_apply hs] at h, fun h ↦
    ⟨hH.subset h, by rwa [id_apply (hH.subset h)]⟩⟩

/-- Restrict the iteration generic to total pairs. Its inverse uses the selector. -/
def totalGenerics :
    {K : Set ZFSet.{u} // IsGeneric (twoStepPoset M P D) K} ≃
      {H : Set ZFSet.{u} // IsGeneric D.booleanStage.total H} where
  toFun K := ⟨_, D.totalEmbedding.preimage_isGeneric K.property⟩
  invFun H := ⟨_, D.totalProjection.preimage_isGeneric H.property⟩
  left_inv K := Subtype.ext (D.projection_preimage_total K.property)
  right_inv H := Subtype.ext (D.total_preimage_projection H.property)

theorem totalGenerics_extend (K : {K : Set ZFSet.{u} // IsGeneric (twoStepPoset M P D) K}) :
    M.extend _ (D.totalGenerics K).property = M.extend _ K.property :=
  D.totalEmbedding_dense.extend_preimage K.property

theorem mem_total_combine (hG : IsGeneric P G) :
    ZFSet.pair p σ ∈ D.totalEmbedding.preimage (TwoStep.combine D hG H) ↔
      p ∈ G ∧ σ ∈ (D.labelEmbedding hG).preimage H := by
  rw [D.mem_total_preimage, TwoStep.mem_combine hG]
  constructor
  · rintro ⟨hs, -, hp, hv⟩
    have ht := (ZFSet.pair_mem_prod.mp hs).2
    exact ⟨hp, ht, by rwa [D.labelEmbedding_apply hG ht]⟩
  · rintro ⟨hp, ht, hv⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hG.subset hp, ht⟩,
      D.pair_of_total (hG.subset hp) ht, hp, by rwa [D.labelEmbedding_apply hG ht] at hv⟩

theorem total_combine_extend (hG : IsGeneric P G) (hH : IsGeneric (D.eval hG) H) :
    M.extend _ (D.totalEmbedding.preimage_isGeneric (TwoStep.combine_isGeneric hG hH)) =
      (M.extend P hG).extend _ ((D.labelEmbedding hG).preimage_isGeneric hH) :=
  (D.totalEmbedding_dense.extend_preimage (TwoStep.combine_isGeneric hG hH)).trans
    ((TwoStep.combine_extend hG hH).trans
      ((D.labelEmbedding_dense hG).extend_preimage hH).symm)

end TopologyByExample.Forcing.ForcedPosetData
