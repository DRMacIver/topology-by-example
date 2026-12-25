/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Values
public import TopologyByExample.Forcing.Boolean.Small

/-!
# Comparing presentations of the induced map

A forcing projection back to the first poset gives the same Boolean map
by pullback, provided that re-embedding the projection weakens a condition.
The induced map can also be taken between the small presentations used
for cardinal arithmetic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q)

private theorem complete_map_compl {A B : Type*} [CompleteBooleanAlgebra A]
    [CompleteBooleanAlgebra B] (f : CompleteLatticeHom A B) (a : A) : f aᶜ = (f a)ᶜ :=
  map_compl' f a

theorem values_eq_pull {r : Q.Conditionsᵒᵈ → P.Conditionsᵒᵈ} (hr : RO.IsProjection r)
    (h : ∀ q, q ≤ i.condition (r q)) : i.values = hr.pull := by
  have hle (a : P.Values) : hr.pull a ≤ i.values a := by
    apply RO.le_iff.mpr
    intro q hq
    have hp := OrderHomClass.mono i.values (RO.principal_le_iff.mpr (hr.mem_pull.mp hq))
    rw [values_principal, RO.principal_le_iff] at hp
    exact RO.mem_of_le (h q) hp
  refine CompleteLatticeHom.ext fun a ↦ le_antisymm ?_ (hle a)
  have hc := hle aᶜ
  rwa [complete_map_compl, complete_map_compl, compl_le_compl_iff_le] at hc

/-- The induced map on the algebras in the smaller universe. -/
def smallValues : CompleteLatticeHom P.SmallValues Q.SmallValues :=
  (Q.smallValuesIso.symm : CompleteLatticeHom Q.Values Q.SmallValues).comp
    (i.values.comp (P.smallValuesIso : CompleteLatticeHom P.SmallValues P.Values))

@[simp]
theorem smallValues_commute (a : P.SmallValues) :
    Q.smallValuesIso (i.smallValues a) = i.values (P.smallValuesIso a) :=
  Q.smallValuesIso.apply_symm_apply _

theorem smallValues_injective : Function.Injective i.smallValues := by
  intro a b h
  apply P.smallValuesIso.injective
  apply i.values_injective
  rw [← smallValues_commute, ← smallValues_commute, h]

@[simp]
theorem smallValues_id (P : ForcingPoset M) :
    (id P).smallValues = CompleteLatticeHom.id P.SmallValues := by
  refine CompleteLatticeHom.ext fun a ↦ P.smallValuesIso.injective ?_
  rw [smallValues_commute, values_id, CompleteLatticeHom.id_apply, CompleteLatticeHom.id_apply]

@[simp]
theorem smallValues_comp (j : CompleteEmbedding Q R) :
    (j.comp i).smallValues = j.smallValues.comp i.smallValues := by
  refine CompleteLatticeHom.ext fun a ↦ R.smallValuesIso.injective ?_
  simp only [CompleteLatticeHom.comp_apply, smallValues_commute, values_comp]

/-- The small Boolean isomorphism induced by a dense embedding. -/
def Dense.smallValuesIso {i : CompleteEmbedding P Q} (hi : i.Dense) :
    P.SmallValues ≃o Q.SmallValues :=
  P.smallValuesIso.trans (hi.valuesIso.trans Q.smallValuesIso.symm)

theorem Dense.smallValuesIso_apply {i : CompleteEmbedding P Q} (hi : i.Dense)
    (a : P.SmallValues) : hi.smallValuesIso a = i.smallValues a := rfl

end TopologyByExample.Forcing.CompleteEmbedding
