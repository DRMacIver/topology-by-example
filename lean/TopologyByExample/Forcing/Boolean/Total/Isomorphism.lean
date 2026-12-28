/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Boolean.Embedding.Comparison
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Reflector.Density
public import TopologyByExample.Forcing.Boolean.Total.Projection

/-!
# The canonical comparison of completed presentations

The projection and inclusion become inverse ground arrows on the positive
completions. The induced Boolean isomorphisms preserve every value coming
from the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)

theorem totalProjection_onPositive :
    D.totalProjection.onPositive.comp D.totalEmbedding.onPositive =
      CompleteEmbedding.id D.booleanStage.total.booleanPoset := by
  rw [← onPositive_comp, D.totalProjection_comp, onPositive_id]

theorem totalEmbedding_onPositive :
    D.totalEmbedding.onPositive.comp D.totalProjection.onPositive =
      CompleteEmbedding.id (twoStepPoset M P D).booleanPoset := by
  have hi := D.totalEmbedding_dense.onPositive_isIso
  rw [hi.unique D.totalProjection_onPositive, hi.comp_inv]

theorem totalEmbedding_onPositive_first :
    D.totalEmbedding.onPositive.comp D.booleanStage.first.onPositive =
      (twoStepFstEmbedding M P D).onPositive := by
  rw [← onPositive_comp, D.totalEmbedding_first]

theorem totalProjection_onPositive_first :
    D.totalProjection.onPositive.comp (twoStepFstEmbedding M P D).onPositive =
      D.booleanStage.first.onPositive := by
  rw [← onPositive_comp, D.totalProjection_first]

theorem total_valuesIso_first (a : P.Values) :
    D.totalEmbedding_dense.valuesIso (D.booleanStage.first.values a) =
      (twoStepFstEmbedding M P D).values a := by
  have he := congrArg CompleteEmbedding.values D.totalEmbedding_first
  rw [values_comp] at he
  exact DFunLike.congr_fun he a

theorem total_internalIso_first (a : P.completion) :
    D.totalEmbedding_dense.internalIso (D.booleanStage.first.internalHom a) =
      (twoStepFstEmbedding M P D).internalHom a :=
  Subtype.ext (D.total_valuesIso_first a.val)

theorem total_smallValuesIso_first (a : P.SmallValues) :
    D.totalEmbedding_dense.smallValuesIso (D.booleanStage.first.smallValues a) =
      (twoStepFstEmbedding M P D).smallValues a := by
  have he := congrArg CompleteEmbedding.smallValues D.totalEmbedding_first
  rw [smallValues_comp] at he
  exact DFunLike.congr_fun he a

theorem total_valuesIso_symm (a : (twoStepPoset M P D).Values) :
    D.totalEmbedding_dense.valuesIso.symm a = D.totalProjection.values a := by
  obtain ⟨x, rfl⟩ := D.totalEmbedding_dense.valuesIso.surjective a
  rw [OrderIso.symm_apply_apply]
  have he := congrArg CompleteEmbedding.values D.totalProjection_comp
  rw [values_comp, values_id] at he
  exact (DFunLike.congr_fun he x).symm

theorem total_hasCCC_iff :
    HasCCC M.carrier D.booleanStage.total ↔ HasCCC M.carrier (twoStepPoset M P D) :=
  D.totalEmbedding_dense.hasCCC_iff.symm

end TopologyByExample.Forcing.ForcedPosetData
