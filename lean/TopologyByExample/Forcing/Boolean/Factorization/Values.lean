/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Comparison
public import TopologyByExample.Forcing.Boolean.Factorization.Embedding
public import TopologyByExample.Forcing.Boolean.Reflector.Principal

/-!
# The Boolean isomorphism and its restriction to the prefix

Density gives an isomorphism of the external complete Boolean algebras.
Its value at a principal open is the precise event used in the comparison.
The isomorphism also restricts to the internal algebras and commutes with
the universe resize of the external algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

open ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D)

/-- The external isomorphism from iteration values to values over `Q`. -/
def valuesIso : (twoStepPoset M P D).Values ≃o Q.Values :=
  h.embedding_dense.valuesIso.trans Q.booleanEmbedding_dense.valuesIso.symm

theorem valuesIso_unit (a : (twoStepPoset M P D).Values) :
    Q.booleanEmbedding.values (h.valuesIso a) = h.embedding.values a :=
  Q.booleanEmbedding_dense.valuesIso.apply_symm_apply _

theorem valuesIso_first (a : P.Values) :
    h.valuesIso ((twoStepFstEmbedding M P D).values a) = i.values a := by
  apply Q.booleanEmbedding.values_injective
  rw [h.valuesIso_unit]
  have he := congrArg CompleteEmbedding.values h.embedding_first
  rw [values_comp, values_comp] at he
  exact DFunLike.congr_fun he a

theorem valuesIso_principal {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P D).P) :
    h.valuesIso (RO.principal ((twoStepPoset M P D).cond s hs)) = (i.factorValue s).val := by
  apply Q.booleanEmbedding.values_injective
  apply Q.booleanPoset.openCode_injective
  rw [h.valuesIso_unit, h.embedding.values_cond hs, ← basicOpen_eq (h.embedding.apply_mem_P hs),
    h.embedding_apply hs, ← Q.booleanEmbedding.mapCode_openCode]
  exact (mapCode_booleanEmbedding (h.positive hs)).symm

/-- The same comparison on the values actually coded in the ground. -/
def internalIso : (twoStepPoset M P D).completion ≃o Q.completion :=
  h.embedding_dense.internalIso.trans Q.booleanEmbedding_dense.internalIso.symm

theorem internalIso_val (a : (twoStepPoset M P D).completion) :
    (h.internalIso a).val = h.valuesIso a.val := by
  apply Q.booleanEmbedding.values_injective
  rw [h.valuesIso_unit]
  exact congrArg Subtype.val (Q.booleanEmbedding_dense.internalIso.apply_symm_apply
    (h.embedding_dense.internalIso a))

theorem internalIso_first (a : P.completion) :
    h.internalIso ((twoStepFstEmbedding M P D).internalHom a) = i.internalHom a := by
  apply Subtype.ext
  rw [h.internalIso_val]
  exact h.valuesIso_first _

theorem internalIso_atCondition {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P D).P) :
    h.internalIso ((twoStepPoset M P D).atCondition hs) = i.factorValue s := by
  apply Subtype.ext
  rw [h.internalIso_val]
  exact h.valuesIso_principal hs

/-- The same comparison on the resized external completions. -/
def smallValuesIso : (twoStepPoset M P D).SmallValues ≃o Q.SmallValues :=
  (twoStepPoset M P D).smallValuesIso.trans (h.valuesIso.trans Q.smallValuesIso.symm)

theorem smallValuesIso_commute (a : (twoStepPoset M P D).SmallValues) :
    Q.smallValuesIso (h.smallValuesIso a) =
      h.valuesIso ((twoStepPoset M P D).smallValuesIso a) :=
  Q.smallValuesIso.apply_symm_apply _

theorem smallValuesIso_first (a : P.SmallValues) :
    h.smallValuesIso ((twoStepFstEmbedding M P D).smallValues a) = i.smallValues a := by
  apply Q.smallValuesIso.injective
  rw [h.smallValuesIso_commute, smallValues_commute, smallValues_commute, h.valuesIso_first]

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
