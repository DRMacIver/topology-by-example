/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Second
public import TopologyByExample.Forcing.Boolean.Quotient.Extension

/-!
# Combining the two generic filters of a named iteration

For every `ForcedPosetData`, the pairs read by a first and a second
generic form a generic of the ground iteration, with exactly the specified
coordinates and final model. This is the converse to `twoStep_generic_split`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcedPosetData M P}
  {G H K : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The second filter used in `twoStep_generic_split`. -/
def readSecond (G K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {y | ∃ p ∈ G, ∃ σ, ZFSet.pair p σ ∈ K ∧ val G σ = y}

/-- Join two generics by pulling back along the second-coordinate comparison. -/
def combine (D : ForcedPosetData M P) (hG : IsGeneric P G) (H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  (secondEmbedding D hG).preimage H

theorem mem_combine {p σ : ZFSet.{u}} :
    ZFSet.pair p σ ∈ combine D hG H ↔
      ZFSet.pair p σ ∈ twoStepP M P D ∧ p ∈ G ∧ val G σ ∈ H := by
  change (_ ∈ ((twoStepFstEmbedding M P D).quotient hG).P ∧
    apply (secondEmbedding D hG).fn _ ∈ H) ↔ _
  rw [mem_first_quotient hG, and_assoc]
  refine and_congr_right fun hs ↦ and_congr_right fun hp ↦ ?_
  rw [secondEmbedding_apply D hG hs hp]

variable (hH : IsGeneric (D.eval hG) H)

include hH in
theorem combine_isGeneric : IsGeneric (twoStepPoset M P D) (combine D hG H) :=
  (twoStepFstEmbedding M P D).generic_of_quotient hG
    ((secondEmbedding D hG).preimage_isGeneric hH)

include hH in
theorem combine_first : (twoStepFstEmbedding M P D).preimage (combine D hG H) = G :=
  (twoStepFstEmbedding M P D).preimage_of_quotient hG
    ((secondEmbedding D hG).preimage_isGeneric hH)

include hH in
theorem combine_second : readSecond G (combine D hG H) = H := by
  ext y
  constructor
  · rintro ⟨p, -, σ, hs, rfl⟩
    exact ((mem_combine hG).mp hs).2.2
  · intro hy
    obtain ⟨p, hp, σ, hs, rfl⟩ := exists_pair_of_eval_mem hG (hH.subset hy)
    exact ⟨p, hp, σ, (mem_combine hG).mpr ⟨hs, hp, hy⟩, rfl⟩

theorem combine_extend :
    M.extend _ (combine_isGeneric hG hH) = (M.extend P hG).extend _ hH :=
  ((twoStepFstEmbedding M P D).extend_generic_of_quotient hG
    ((secondEmbedding D hG).preimage_isGeneric hH)).symm.trans
      ((secondEmbedding_dense D hG).extend_preimage hH)

theorem readSecond_push (hK : IsGeneric ((twoStepFstEmbedding M P D).quotient hG) K) :
    readSecond G K = (secondEmbedding D hG).push K := by
  have h := combine_second hG ((secondEmbedding_dense D hG).push_isGeneric hK)
  rw [combine, (secondEmbedding_dense D hG).preimage_push hK] at h
  exact h

theorem combine_readSecond (hK : IsGeneric (twoStepPoset M P D) K)
    (he : (twoStepFstEmbedding M P D).preimage K = G) : combine D hG (readSecond G K) = K := by
  have hk := ((twoStepFstEmbedding M P D).quotient_generic_iff hG).mpr ⟨hK, he⟩
  rw [readSecond_push hG hk, combine, (secondEmbedding_dense D hG).preimage_push hk]

end TopologyByExample.Forcing.TwoStep
