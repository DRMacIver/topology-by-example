/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.ConeEmbedding
public import TopologyByExample.Forcing.Boolean.Embedding.Comparison

/-!
# Recovering the original complete embedding

Passing to the coded positive cone and back to its completion preserves
the maps as well as the objects. The comparison is compatible with both
the external and the small presentations of the completion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

open OrderDual

namespace TopologyByExample.Forcing.BooleanForcing

variable {A B : Type u} [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B]
  [Nontrivial A] [Nontrivial B]

theorem valuesIso_principal (a : Positive A) :
    valuesIso A (RO.principal ((poset A).cond _ (coneCode_mem a))) = val a := by
  let e := codeIso (Positive A)ᵒᵈ
  have h : e.symm.dual ((poset A).cond _ (coneCode_mem a)) = a :=
    congrArg ofDual (e.symm_apply_apply (toDual a))
  exact (congrArg (positiveIso A) ((RO.congr_principal e.symm.dual
    ((poset A).cond _ (coneCode_mem a))).trans (congrArg RO.principal h))).trans
      (positiveIso_principal a)

variable (f : CompleteLatticeHom A B) (hf : Function.Injective f)

theorem coneEmbedding_condition (a : Positive A) :
    (coneEmbedding f hf).condition ((poset A).cond _ (coneCode_mem a)) =
      (poset B).cond _ (coneCode_mem (onCone f hf a)) :=
  congrArg toDual (Subtype.ext (coneEmbedding_apply f hf a))

private theorem coneEmbedding_principal (p : (poset A).Conditionsᵒᵈ) :
    valuesIso B (RO.principal ((coneEmbedding f hf).condition p)) =
      f (valuesIso A (RO.principal p)) := by
  obtain ⟨a, ha⟩ := exists_coneCode (ofDual p).property
  have h : (poset A).cond _ (coneCode_mem a) = p := congrArg toDual (Subtype.ext ha)
  rw [← h, coneEmbedding_condition, valuesIso_principal, valuesIso_principal]
  rfl

theorem coneEmbedding_values (a : (poset A).Values) :
    valuesIso B ((coneEmbedding f hf).values a) = f (valuesIso A a) := by
  rw [← RO.iSup_principal a]
  simp only [map_iSup, CompleteEmbedding.values_principal, coneEmbedding_principal]

theorem coneEmbedding_smallValues (a : (poset A).SmallValues) :
    smallIso B ((coneEmbedding f hf).smallValues a) = f (smallIso A a) := by
  change valuesIso B ((poset B).smallValuesIso _) = f (valuesIso A ((poset A).smallValuesIso a))
  rw [CompleteEmbedding.smallValues_commute, coneEmbedding_values]

end TopologyByExample.Forcing.BooleanForcing
