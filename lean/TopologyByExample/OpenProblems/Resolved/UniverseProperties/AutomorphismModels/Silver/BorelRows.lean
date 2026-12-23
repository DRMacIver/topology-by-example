/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.TrivialInPowerRows.Ground
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.LaverRandomSteps
import TopologyByExample.Forcing.TrivialMiller.Values

/-!
# Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing, each at a reaching set of limit stages, and Laver forcing at the other
even stages. The Laver reals give `𝔟 > ℵ₁`. Each element of the last model belongs to a countable
elementary submodel over which some point of the ground model is random, so `𝔰 = ℵ₁`. All iterands
keep the points off narrow lists of strings, so Borel's conjecture holds in the last model, and
hence `cov(ℳ) = ℵ₁`. Each automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. If the poset destroying Souslin trees is used at the odd stages, then
there are no Souslin trees. If random forcing is used there, then the Souslin trees of the ground
model remain. The collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_laver_random`: the models without Souslin trees.
* `exists_tree_laver_random`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows Forcing.Silver
open Forcing.CreatureModel Forcing.RowHitting Forcing.TrivialMiller
open TopologyByExample.Forcing.BranchingTower
open Forcing.RandomPoint Forcing.LaverHitting

variable {M : CTM.{u}} {T : ZFSet.{u}}

/-- The iterands at the even stages satisfy the isomorphism condition. -/
private theorem supplies_even_isPicIn' (hT : T ∈ M.carrier) :
    Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT) (laverIterSpec M))
      fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
    (supplies_mix hT (supplies_random_isPicIn M) supplies_silver_isPicIn)
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)

/-- The invariants of the last model. -/
private theorem invariantValues_laver (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    {C : CSIterSpec M (aleph2In M.carrier)} (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCs : ∀ {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}, RandomGuess.IsGround M.carrier ι r U →
      (∀ T ∈ pointSystems M.carrier U, T.Merges O J) →
        Supplies C (TrivialMiller.PointSteps M.carrier U O J))
    (hCl : Supplies C StageSteps) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (silverMix (randomSpec M) (laverIterSpec M) C hT)
      (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    InvariantValues (M.extend _ hG).carrier true true true false true true false := by
  have := (M.extend _ hG).model
  have hAll : AllPic (silverMix (randomSpec M) (laverIterSpec M) C hT) :=
    allPic_alternate (supplies_even_isPicIn' hT) hC
  obtain ⟨ι, r, U, h⟩ := RandomGuess.exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_points M.carrier U
  obtain ⟨p, hp, hL⟩ := exists_groundSteps_laver h O J
  have hs := splittingNumber_of_steps h hO hJ hp hm hAll.proper (fun _ hγ _ hK ↦
    alternate_stage (supplies_limitMix (supplies_mix hT
      ((supplies_random_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps)
      ((supplies_silver_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps))
      (supplies_laver.mono fun N _ h ↦ h ▸ hL N))
      ((hCs h hm).mono fun _ _ ↦ groundSteps_of_pointSteps) hγ hK) hG
  have hB := borelIn_of_steps hCH hAll supplies_laver.cofinally_nonlimit (fun _ hγ _ hK ↦
    alternate_stage (supplies_limitMix (supplies_mix hT supplies_random_stageSteps
      supplies_silver_stageSteps) supplies_laver_stageSteps) hCl hγ hK) hG
  exact .of_laver hs
    (hAll.not_bounding hCH hG supplies_laver_addsDominating.cofinally_nonlimit) hB

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_laver (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T)) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCk : Supplies C fun N Q ↦ KeepsEscape N.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (silverMix (randomSpec M) (laverIterSpec M) C hT)
      (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier :=
  automorphismsInducedIn_silverMix hCH hT h1 h2 (supplies_random_isPicIn M)
    (supplies_random_keepsEscape M) (supplies_random_separable M)
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (supplies_laver.mono fun _ _ h ↦ h ▸ laverPoset_keepsEscape) hC hCk hG

/-- **Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`, without Souslin trees.** A
model of `𝔠 = ℵ₂` with `𝔰 = cov(ℳ) = ℵ₁` and `𝔟 = 𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, without Souslin trees and without uncountable `Q`-sets, in which Borel's conjecture
holds and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_noTree_laver_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withoutTree true true true true false true true false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hDa : Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT) (laverIterSpec M))
      AddsReal :=
    supplies_limitMix (supplies_mix hT
      ((supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal))
      (supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (mix (randomSpec M) (silverSpec M) hT) (laverIterSpec M))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) (supplies_even_isPicIn' hT) hDa hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((invariantValues_laver hCH hT hR (fun h _ ↦ supplies_treePoset_pointSteps h _ _)
      (supplies_treePoset_stageSteps _ _) hG).cell_withoutTree true hc (iff_of_true rfl hp)) hS hQ,
    hc, automorphismsInducedIn_laver hCH hT h1 h2 hR
      ((supplies_treePoset_rowPreserving _ _).mono fun _ _ h ↦ h.keepsEscape) hG⟩

/-- **Trivial automorphisms with Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`, and with a Souslin tree.** A
model of `𝔠 = ℵ₂` with `𝔰 = cov(ℳ) = ℵ₁` and `𝔟 = 𝔡 = non(ℳ) = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, with a Souslin tree and without uncountable `Q`-sets, in which Borel's conjecture
holds and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with
finite rows. -/
theorem exists_tree_laver_random (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withTree true true true true false true true false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  have hs := supplies_random_preservesSouslin M
  have hDs := supplies_limitMix (supplies_mix hT hs supplies_silver_preservesSouslin)
    (supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N)
  have hC := supplies_random_isPicIn M
  have hAll : AllPic (silverMix (randomSpec M) (laverIterSpec M) (randomSpec M) hT) :=
    allPic_alternate (supplies_even_isPicIn' hT) hC
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (silverMix (randomSpec M) (laverIterSpec M)
    (randomSpec M) hT) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (cofinally_silverMix_left hT h1
    ((supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre))
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨S, hSM, hS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hSG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hs hγ hK H hH S (subset_genericExtension _ hK.one_mem hSM))
      hSM hS _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((invariantValues_laver hCH hT hC supplies_random_pointSteps supplies_random_stageSteps
      hG).cell_withTree true hc (iff_of_true rfl hp))
      ⟨S, subset_genericExtension _ hG.one_mem hSM, hSG⟩, hc,
    automorphismsInducedIn_laver hCH hT h1 h2 hC (supplies_random_keepsEscape M) hG⟩

assert_standard_axioms exists_noTree_laver_random
assert_standard_axioms exists_tree_laver_random

end TopologyByExample.TrivialGluing
