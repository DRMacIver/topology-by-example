/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.GroundSystems
public import TopologyByExample.Forcing.StemForcing.Laver.Reading
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.StemForcing.Laver.Stems
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# The one-step property of Laver forcing for tests with values

Let `a` be a point of the Cantor space and `S` a sequence of finite sets of natural numbers. Laver
forcing preserves good submodels for the system of tests given by `a` and `S`: the point `a` avoids
all small open sets and the sequence `S` catches almost all prescribed values in the generic
extensions of the submodel.

In particular, consider the systems of tests given by the points and the slaloms of the stages of a
construction in a ground model `M`. In every larger model with the same countable ordinals Laver
forcing has the one-step property for all these systems. The only parameter from the ground model
is one set, which depends neither on the system nor on the larger model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomKept

open TransitiveModel PartitionTight PPointLimit RandomGuess MeasuredQSet MeasuredModel CreatureQSet
open ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {ι r O J z d : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {a : ℕ → Bool}
  {S : ℕ → Set ℕ}

/-- The relation between Laver trees and their stems belongs to each submodel which contains the set
of all conditions. -/
private theorem exists_laverStems (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ st : ZFSet.{u},
    (∀ X t, ZFSet.pair X t ∈ st ↔ Stem.LaverStem V X t) ∧
      ∀ {θ N : ZFSet.{u}}, Model V θ N → laverP V ∈ N → st ∈ N := by
  refine ⟨ZFSet.sep (fun z ↦ ∃ X ∈ laverP V, ∃ t ∈ finSeqs ZFSet.omega, z = ZFSet.pair X t ∧
    t ∈ X ∧ (∀ u ∈ X, (∀ a ∈ u, a ∈ t) ∨ ∀ a ∈ t, a ∈ u) ∧ ∀ u ∈ X, (∀ a ∈ t, a ∈ u) →
      ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧ ∃ w ∈ X, w = snoc u k)
        (ZFSet.prod (laverP V) (finSeqs ZFSet.omega)), fun X t ↦ ?_, fun hm hP ↦ ?_⟩
  · refine ZFSet.mem_sep.trans ?_
    simp only [exists_eq_right]
    constructor
    · rintro ⟨-, X', hX, t', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hX, h⟩
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h.1, h.seq⟩, X, h.1, t, h.seq, rfl, h.2⟩
  · have hne : ∃ a, a ∈ _ := ⟨_, hP⟩
    have hω := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
    have hF := elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hω hω
    have hv (i : ℕ) : BTerm _ fun ρ ↦ ρ i := .var hne i
    exact sep_mem_model hm (prod_mem_submodel hm hP hF)
      (by bdef hne [Stem.bdef_snoc (hv _) (hv _) (hv _)])

attribute [local irreducible] OneStepR

/-- **The one-step property of Laver forcing** for a system of tests with values. -/
theorem oneStepR_laver (hTI : (valueTests M.carrier a S d).IsIn M.carrier)
    (hU : pointCode a S ∈ reals M.carrier)
    (hJ : MergesR (valueTests M.carrier a S d) rates O J)
    (hz : ∀ {θ N : ZFSet.{u}}, Model M.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N) :
    OneStepR M (valueTests M.carrier a S d) rates (laverPoset M.carrier) z := by
  obtain ⟨st, hst, hstN⟩ := exists_laverStems M.carrier
  exact Stem.oneStepR_stemmed Stem.stemmed_laver hst hTI hU hJ
    fun hm hzN hP _ ↦ ⟨hz hm hzN, hstN hm hP⟩

/-- **Laver forcing over larger models has the one-step property for all systems of the ground
model**, with one parameter from the ground model. -/
theorem exists_oneStepR_laver_base (hB : IsBase M.carrier ι r U) : ∃ z₀ ∈ M.carrier,
    ∀ N : CTM.{u}, M.carrier ⊆ N.carrier → aleph1In N.carrier = aleph1In M.carrier →
      ∀ δ ∈ aleph1In M.carrier, ∀ l, IsRegularCardinalIn N.carrier l →
        powersetIn N.carrier (powersetIn N.carrier (laverPoset N.carrier).P) ∈
          heredCardLtIn N.carrier l →
        OneStepR N (baseSystem M.carrier U δ) MeasuredQSet.rates (laverPoset N.carrier)
          (ZFSet.pair z₀ (heredCardLtIn N.carrier l)) := by
  obtain ⟨O, hO, J, hJ, hOJ⟩ := exists_mergesR M.carrier
  refine ⟨ZFSet.pair primSet (ZFSet.pair O J), pair_mem primSet_mem (pair_mem hO hJ),
    fun N hMN h1 δ hδ l _ _ ↦ ?_⟩
  obtain ⟨st, hst, hstN⟩ := exists_laverStems N.carrier
  refine Stem.oneStepR_baseSystem hB hMN h1 hδ Stem.stemmed_laver hst (hOJ _ _ _)
    fun {θ K} hm hz hP _ ↦ ?_
  have hp {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ K) : x ∈ K ∧ y ∈ K :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨h2, h3⟩ := hp (hp hz).1
  exact ⟨⟨h2, hp h3⟩, hstN hm hP⟩

end TopologyByExample.Forcing.RandomKept
