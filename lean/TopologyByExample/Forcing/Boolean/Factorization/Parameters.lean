/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Names
public import TopologyByExample.Forcing.Boolean.Factorization.Generic
public import TopologyByExample.Forcing.Boolean.Factorization.Positive

/-!
# Transport of actual names in the factorization square

The two paths out of the prefix agree on the original set-coded names.
On the positive completions there is a literal inverse translation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D) {τ : ZFSet.{u}}

theorem mapName_first (τ : ZFSet.{u}) :
    h.embedding.mapName ((twoStepFstEmbedding M P D).mapName τ) =
      Q.booleanEmbedding.mapName (i.mapName τ) := by
  rw [← mapName_comp, h.embedding_first, mapName_comp]

theorem mapName_positive_first (τ : ZFSet.{u}) :
    h.onPositive.mapName ((twoStepFstEmbedding M P D).onPositive.mapName τ) =
      i.onPositive.mapName τ := by
  rw [← mapName_comp, h.onPositive_first]

theorem inverse_mapName (ht : IsName (twoStepPoset M P D).booleanPoset.P τ) :
    h.onPositive_isIso.inv.mapName (h.onPositive.mapName τ) = τ := by
  rw [← mapName_comp, h.onPositive_isIso.inv_comp, mapName_id ht]

theorem mapName_inverse (ht : IsName Q.booleanPoset.P τ) :
    h.onPositive.mapName (h.onPositive_isIso.inv.mapName τ) = τ := by
  rw [← mapName_comp, h.onPositive_isIso.comp_inv, mapName_id ht]

theorem positive_preimage {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    h.onPositive.preimage (Q.booleanEmbedding.push H) =
      (twoStepPoset M P D).booleanEmbedding.push (h.pairs H) := by
  have e := (twoStepPoset M P D).booleanEmbedding_dense.push_preimage
    (h.onPositive.preimage_isGeneric (Q.booleanEmbedding_dense.push_isGeneric hH))
  rw [← preimage_comp, h.onPositive_unit] at e
  exact e.symm

theorem val_inverse {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (ht : IsName Q.booleanPoset.P τ) :
    val ((twoStepPoset M P D).booleanEmbedding.push (h.pairs H))
        (h.onPositive_isIso.inv.mapName τ) =
      val (Q.booleanEmbedding.push H) τ := by
  rw [← h.positive_preimage hH,
    ← h.onPositive.val_mapName (h.onPositive_isIso.inv.isName_mapName ht), h.mapName_inverse ht]

theorem val_mapName {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (ht : IsName (twoStepPoset M P D).booleanPoset.P τ) :
    val (Q.booleanEmbedding.push H) (h.onPositive.mapName τ) =
      val ((twoStepPoset M P D).booleanEmbedding.push (h.pairs H)) τ := by
  rw [h.onPositive.val_mapName ht, h.positive_preimage hH]

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
