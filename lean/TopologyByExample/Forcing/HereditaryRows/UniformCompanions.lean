/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Scheduling companions defined in the intermediate model

A uniform relation between the iterand and the listed relation can be interpreted directly
in the intermediate model. It suffices to find companions under the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset

/-- A uniform stage requirement with one ground parameter. The arguments
of the formula are the companion, the proposal, `ω₁` and the parameter. -/
@[expose] def CompanionFormula (M : CTM.{u})
    (Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ c ∈ M.carrier, ∃ Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (Uniform fun V _ ρ ↦ Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V →
        ∀ R S, Φ V R S (aleph1In M.carrier) c ↔ Q V R S

theorem CompanionFormula.of_uniform (M : CTM.{u})
    {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (hu : Uniform fun V _ ρ ↦ Q V (ρ 0) (ρ 1)) : CompanionFormula M Q :=
  ⟨∅, empty_mem _, fun V _ R S _ _ ↦ Q V R S, hu, fun _ _ _ _ _ ↦ Iff.rfl⟩

/-- If every relation on `ω₁` has a companion in each intermediate model, we can iterate
such companions and use a companion of each listed name at arbitrarily late stages. -/
theorem exists_companions_of_formula (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (hu : CompanionFormula M Q)
    (hQ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V →
      aleph1In V = aleph1In M.carrier → CHIn V →
      ∀ S ∈ V, S ⊆ ZFSet.prod (aleph1In V) (aleph1In V) →
        ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Q V R S) :
    ∃ B : Book M, B.SchedulesCompanions Q ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        ∃ S ∈ (M.extend _ hK).carrier, Q (M.extend _ hK).carrier (B.rel hα K) S := by
  obtain ⟨c, hc, Φ, ⟨φ, hφ⟩, hdef⟩ := hu
  have hp : PureFormula fun V ρ ↦ Realize V φ ρ := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  have spec {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {R S : ZFSet.{u}}
      (hR : R ∈ V) (hS : S ∈ V) :
      Realize V φ (Avoid.env R S (aleph1In M.carrier) c) ↔ Q V R S :=
    (hφ V _ fun
      | 0 => hR
      | 1 => hS
      | 2 => hV aleph1In_mem
      | _ + 3 => hV hc).trans (hdef V hV R S)
  obtain ⟨B, each, late⟩ := exists_companions M hGCH hp hc fun B α hα K hK S hS hs ↦ by
    have hV : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have he := B.aleph1_stage (B.index_lt hα) hK
    obtain ⟨R, hR, hr, h⟩ := hQ (V := (M.extend _ hK).carrier) hV he
      (B.chIn_stage (gchIn_implies_chIn hGCH) hα hK) S hS (he.symm ▸ hs)
    exact ⟨R, hR, he ▸ hr, (spec hV hR hS).mpr h⟩
  have step {α F} (hα : α ∈ aleph2In M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
      {K} (hK : IsGeneric (B.poset (B.index_lt hα)) K) :=
    (spec (V := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
      (B.listed_mem _ (B.name_mem hα) hK) (B.listed_mem _ hF hK)).mp
  refine ⟨B, fun F hF γ hγ ↦ ?_, fun α hα K hK ↦ ?_⟩
  · obtain ⟨α, hα, hγα, h⟩ := late F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ step hα hF hK (h K hK)⟩
  · obtain ⟨F, hF, h⟩ := each α hα
    exact ⟨_, B.listed_mem _ hF hK, step hα hF hK (h K hK)⟩

/-- The parameter-free case of companion bookkeeping. -/
theorem exists_uniform_companions (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (hu : Uniform fun V _ ρ ↦ Q V (ρ 0) (ρ 1))
    (hQ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V → CHIn V →
      ∀ S ∈ V, S ⊆ ZFSet.prod (aleph1In V) (aleph1In V) →
        ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Q V R S) :
    ∃ B : Book M, B.SchedulesCompanions Q ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        ∃ S ∈ (M.extend _ hK).carrier, Q (M.extend _ hK).carrier (B.rel hα K) S :=
  exists_companions_of_formula M hGCH (.of_uniform M hu) fun h _ ↦ hQ h

assert_standard_axioms exists_companions_of_formula

end TopologyByExample.Forcing.Book
