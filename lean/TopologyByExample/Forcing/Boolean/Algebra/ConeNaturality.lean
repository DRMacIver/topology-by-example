/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.CompletionCone
public import TopologyByExample.Forcing.Boolean.Algebra.ConeRecovery

/-!
# Naturality of the dense embedding into the positive cone

The map of posets defined by a presentation induces exactly the given
isomorphism of completions. A commuting square on Boolean values then
gives a commuting square of maps to the corresponding positive cones.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.BooleanForcing

universe u

open OrderDual

variable {P Q : ForcingPoset (Set.univ : Set ZFSet.{u})}
    {A B : Type u} [CompleteBooleanAlgebra A] [CompleteBooleanAlgebra B]
    [Nontrivial A] [Nontrivial B]

/-- Action of the coded graph at a given member of the forcing order. -/
theorem presentationMap_apply_mem (e : P.Values ≃o B) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (presentationMap e).fn p = coneCode (presented e ⟨p, hp⟩) :=
  presentationMap_apply e ⟨p, hp⟩

/-- Action of the induced map between the preorders of conditions. -/
theorem presentationMap_condition (e : P.Values ≃o B) (p : P.Conditionsᵒᵈ) :
    (presentationMap e).condition p =
      (poset B).cond _ (coneCode_mem (presented e (ofDual p))) :=
  congrArg toDual (Subtype.ext (presentationMap_apply e (ofDual p)))

/-- The induced complete map recovers the specified isomorphism. -/
theorem presentationMap_values (e : P.Values ≃o B) (x : P.Values) :
    valuesIso B ((presentationMap e).values x) = e x := by
  rw [← RO.iSup_principal x]
  simp only [map_iSup, CompleteEmbedding.values_principal, presentationMap_condition,
    valuesIso_principal]
  rfl

/-- The same comparison using the small presentations on both sides. -/
theorem presentationMap_smallValues (e : P.Values ≃o B) (x : P.SmallValues) :
    smallIso B ((presentationMap e).smallValues x) = e (P.smallValuesIso x) := by
  change valuesIso B ((poset B).smallValuesIso _) = _
  rw [CompleteEmbedding.smallValues_commute, presentationMap_values]

/-- A commuting square for values induces a commuting square for conditions. -/
theorem presentationMap_natural_of (e : P.Values ≃o A) (d : Q.Values ≃o B)
    (i : CompleteEmbedding P Q) (f : CompleteLatticeHom A B) (hf : Function.Injective f)
    (hc : ∀ x, d (i.values x) = f (e x)) :
    (presentationMap d).comp i = (coneEmbedding f hf).comp (presentationMap e) := by
  apply CompleteEmbedding.ext
  intro p hp
  rw [CompleteEmbedding.comp_apply _ _ hp, CompleteEmbedding.comp_apply _ _ hp,
    presentationMap_apply_mem _ (i.apply_mem_P hp), presentationMap_apply_mem _ hp,
    coneEmbedding_apply]
  apply congrArg coneCode
  apply val_injective
  have h := hc (RO.principal (P.cond p hp))
  rw [CompleteEmbedding.values_cond] at h
  exact h

/-- Naturality for the canonical choice of the small completion. -/
theorem presentationMap_natural [Nontrivial P.SmallValues] [Nontrivial Q.SmallValues]
    (i : CompleteEmbedding P Q) :
    (presentationMap Q.smallValuesIso.symm).comp i =
      (coneEmbedding i.smallValues i.smallValues_injective).comp
        (presentationMap P.smallValuesIso.symm) := by
  apply presentationMap_natural_of
  intro x
  apply Q.smallValuesIso.injective
  rw [OrderIso.apply_symm_apply, CompleteEmbedding.smallValues_commute,
    OrderIso.apply_symm_apply]

/-- Presenting the positive cone by its original algebra gives the identity. -/
theorem presentationMap_valuesIso (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B] :
    presentationMap (valuesIso B) = CompleteEmbedding.id (poset B) := by
  apply CompleteEmbedding.ext
  intro p hp
  obtain ⟨a, rfl⟩ := exists_coneCode hp
  rw [presentationMap_apply_mem _ hp, CompleteEmbedding.id_apply hp]
  exact congrArg coneCode (val_injective (valuesIso_principal a))

/-- Composing the canonical presentation with the comparison back to
the original algebra gives the identity on the coded cone. -/
theorem coneEmbedding_smallIso_comp_presentationMap (B : Type u)
    [CompleteBooleanAlgebra B] [Nontrivial B] [Nontrivial (poset B).SmallValues]
    (f : CompleteLatticeHom (poset B).SmallValues B)
    (hf : Function.Injective f) (he : ∀ a, f a = smallIso B a) :
    (coneEmbedding f hf).comp (presentationMap (poset B).smallValuesIso.symm) =
      CompleteEmbedding.id (poset B) := by
  have h := presentationMap_natural_of (poset B).smallValuesIso.symm (valuesIso B)
    (CompleteEmbedding.id (poset B)) f hf (by
      intro x
      rw [CompleteEmbedding.values_id, CompleteLatticeHom.id_apply, he]
      change valuesIso B x = valuesIso B ((poset B).smallValuesIso _)
      rw [OrderIso.apply_symm_apply])
  rw [presentationMap_valuesIso, CompleteEmbedding.comp_id] at h
  exact h.symm

end TopologyByExample.Forcing.BooleanForcing
