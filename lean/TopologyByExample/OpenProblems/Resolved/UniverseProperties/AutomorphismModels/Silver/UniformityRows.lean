/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse
import TopologyByExample.Forcing.TrivialInPowerRows.Ground
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing, each at a reaching set of limit stages, and the forcing with promises
at the other even stages. All these posets are bounding, so `𝔡 = ℵ₁` in the last model, and hence
`𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. The random reals give `non(ℳ) > ℵ₁`. All promises are met, so Cantor space
has no partition into `ℵ₁` closed sets. Each automorphism of the subsets of `ω` modulo finite sets
is induced by a relation with finite rows. If the poset destroying Souslin trees is used at the
odd stages, then there are no Souslin trees. If random forcing is used there, then the Souslin
trees of the ground model remain. The collapse of the power set of `ω₁` gives models of `2^ℵ₁ =
𝔠`.

* `exists_noTree_uniformity`: the models without Souslin trees.
* `exists_tree_uniformity`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows Forcing.Silver
open Forcing.RowHitting TopologyByExample.Forcing.BranchingTower

variable {M : CTM.{u}} {T : ZFSet.{u}}

/-- When the forcing with promises is used at the even stages which are not limits, all promises are
met. -/
private theorem promiseStages_nonlimit (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (A C : CSIterSpec M (aleph2In M.carrier)) :
    PromiseStages (alternate (limitMix A (promiseSpec M hκ ho)) C)
      (evens (aleph2In M.carrier) \ limits (aleph2In M.carrier)) := by
  refine .of_eq (sdiff_mem (evens_mem hκ) (limits_mem hκ)) (fun α hα ↦ ?_) hκ ho fun β hβ ↦ ?_
  · obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
    have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
    have h1 := hsucc γ hγ
    have h2 := hsucc _ h1
    refine ⟨_, h2, ZFSet.mem_sdiff.mpr ⟨(succ_mem_evens h1 h2).mpr fun h ↦
      (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl), fun h ↦
        ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))⟩,
      fun x hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hαγ hx))⟩
  · obtain ⟨he, hl⟩ := ZFSet.mem_sdiff.mp hβ
    simp only [alternate, limitMix, mix, ite_eq_right hl, ite_eq_left he, and_self]

/-- The iteration of Silver forcing, random forcing and the forcing with promises, with the iterand
`C` at the odd stages. -/
private noncomputable abbrev boundingMix (hT : T ∈ M.carrier)
    (C : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  silverMix (randomSpec M) (promiseSpec M aleph2In_mem isOrdinal_aleph2In) C hT

/-- The iterands at the even stages satisfy the isomorphism condition. -/
private theorem supplies_even_isPicIn (hT : T ∈ M.carrier) :
    Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT)
      (promiseSpec M aleph2In_mem isOrdinal_aleph2In)) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
    (supplies_mix hT (supplies_random_isPicIn M) supplies_silver_isPicIn)
    (supplies_promise_isPicIn M _ _)

/-- The invariants of the last model. -/
private theorem invariantValues (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q) (hCb : Supplies C GivesBounding)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (boundingMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    InvariantValues (M.extend _ hG).carrier true false false false true false false := by
  have := (M.extend _ hG).model
  have hAll : AllPic (boundingMix hT C) := allPic_alternate (supplies_even_isPicIn hT) hC
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_limitMix (supplies_mix hT (supplies_random_givesBounding M)
        supplies_silver_givesBounding) (supplies_promise_givesBounding M _ _)) hCb hG)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (cofinally_silverMix_left hT h1 (supplies_random_makesMeagre M))))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
      ((promiseStages_nonlimit _ _ _ _).avoiding hCH hAll hG)))

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_mix (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T)) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCk : Supplies C fun N Q ↦ KeepsEscape N.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (boundingMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier :=
  automorphismsInducedIn_silverMix hCH hT h1 h2 (supplies_random_isPicIn M)
    (supplies_random_keepsEscape M) (supplies_random_separable M) (supplies_promise_isPicIn M _ _)
    ((supplies_promise_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape) hC hCk hG

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)` and without Souslin trees.** A model of `𝔠 = ℵ₂`
with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`, without Souslin
trees and without uncountable `Q`-sets, in which Cantor space has no partition into `ℵ₁` closed sets
and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite
rows. -/
theorem exists_noTree_uniformity (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withoutTree true true false false false true false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hDa : Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT)
      (promiseSpec M aleph2In_mem isOrdinal_aleph2In)) AddsReal :=
    supplies_limitMix (supplies_mix hT
      ((supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre)
      (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal))
      (supplies_promise_addsReal M _ _)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (mix (randomSpec M) (silverSpec M) hT) (promiseSpec M aleph2In_mem
      isOrdinal_aleph2In))) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) (supplies_even_isPicIn hT) hDa hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((invariantValues hCH hT h1 hR (supplies_treePoset_givesBounding _ _) hG).cell_withoutTree true
      hc (iff_of_true rfl hp)) hS hQ, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hR
      ((supplies_treePoset_rowPreserving _ _).mono fun _ _ h ↦ h.keepsEscape) hG⟩

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)` and with a Souslin tree.** A model of `𝔠 = ℵ₂`
with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`, with a Souslin
tree and without uncountable `Q`-sets, in which Cantor space has no partition into `ℵ₁` closed sets
and each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite
rows. -/
theorem exists_tree_uniformity (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withTree true true false false false true false false).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  have hs := supplies_random_preservesSouslin M
  have hDs := supplies_limitMix (supplies_mix hT hs supplies_silver_preservesSouslin)
    ((supplies_promise_finitelyDecisive M aleph2In_mem isOrdinal_aleph2In).mono
      fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
  have hC := supplies_random_isPicIn M
  have hAll : AllPic (boundingMix hT (randomSpec M)) :=
    allPic_alternate (supplies_even_isPicIn hT) hC
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (boundingMix hT (randomSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (cofinally_silverMix_left hT h1
    ((supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre))
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨S, hSM, hS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hSG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hs hγ hK H hH S (subset_genericExtension _ hK.one_mem hSM))
      hSM hS _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((invariantValues hCH hT h1 hC (supplies_random_givesBounding M) hG).cell_withTree true hc
      (iff_of_true rfl hp)) ⟨S, subset_genericExtension _ hG.one_mem hSM, hSG⟩, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hC (supplies_random_keepsEscape M) hG⟩

assert_standard_axioms exists_noTree_uniformity
assert_standard_axioms exists_tree_uniformity

end TopologyByExample.TrivialGluing
