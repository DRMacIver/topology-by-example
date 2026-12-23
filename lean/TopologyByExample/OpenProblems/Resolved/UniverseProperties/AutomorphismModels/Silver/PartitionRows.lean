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
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.TrivialGluing.RandomLines
import TopologyByExample.Forcing.TrivialGluing.SilverLines
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse
import TopologyByExample.Forcing.TrivialInPowerRows.Ground
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands

/-!
# Trivial automorphisms, `𝔡 = ℵ₁ < non(ℳ)` and a partition of Cantor space

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing at the even stages, with each of them at a reaching set of limit stages.
All these posets are bounding, so `𝔡 = ℵ₁` in the last model, and hence `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. The
random reals give `non(ℳ) > ℵ₁`. All iterands have the one-step preservation property for the
lines of a partition of the Cantor space of the ground model into closed sets, so the Cantor space
of the last model is a union of `ℵ₁` pairwise disjoint nonempty closed sets. Each automorphism of
the subsets of `ω` modulo finite sets is induced by a relation with finite rows. If the poset
destroying Souslin trees is used at the odd stages, then there are no Souslin trees. If random
forcing is used there, then the Souslin trees of the ground model remain. The collapse of the
power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_partition`: the models without Souslin trees.
* `exists_tree_partition`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.TrivialInPowerRows Forcing.Silver Forcing.PartitionTight Forcing.PPointLimit
open Forcing.PartitionForcing Forcing.PartitionForcing.Different Forcing.RowHitting
open TopologyByExample.Forcing.BranchingTower

variable {M : CTM.{u}} {T : ZFSet.{u}}

/-- The finite subsets of a set of a model are the same in all larger models. -/
private theorem finSubsets_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) {A : ZFSet.{u}} (hA : A ∈ V) : b3FinSubsetsIn W A = b3FinSubsetsIn V A := by
  ext F
  rw [mem_b3FinSubsetsIn hA, mem_b3FinSubsetsIn (h hA)]
  constructor
  · rintro ⟨-, hFA, hF⟩
    have hfin : {x | x ∈ F}.Finite := hF.finite
    obtain ⟨F', hF', he⟩ := finite_mem hfin fun x hx ↦ TransitiveModel.trans hA (hFA hx)
    obtain rfl : F' = F := ZFSet.ext he
    exact ⟨hF', hFA, isFiniteIn_of_finite hF' hfin⟩
  · rintro ⟨hFV, hFA, hF⟩
    exact ⟨h hFV, hFA, isFiniteIn_of_finite (h hFV) hF.finite⟩

/-- The iteration of Silver forcing and random forcing, with the iterand `C` at the odd stages. -/
private noncomputable abbrev partitionMix (hT : T ∈ M.carrier)
    (C : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  silverMix (randomSpec M) (randomSpec M) C hT

/-- The iterands at the even stages satisfy the isomorphism condition. -/
private theorem supplies_even_isPicIn (hT : T ∈ M.carrier) :
    Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT) (randomSpec M))
      fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
    (supplies_mix hT (supplies_random_isPicIn M) supplies_silver_isPicIn)
    (supplies_random_isPicIn M)

/-- There are a tower and a family of closed sets whose lines are preserved by Silver forcing and by
random forcing. -/
private theorem exists_lines_mix (hCH : CHIn M.carrier) : ∃ C B A e X : ZFSet.{u},
    PartitionQSet.Lines M.carrier C B A e X ∧
      Supplies (silverSpec M) (fun N Q ↦
        PreservesLines N.carrier Q C (Index M.carrier) B X) ∧
      Supplies (randomSpec M) fun N Q ↦
        PreservesLines N.carrier Q C (Index M.carrier) B X := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (pair_mem (b3FinSubsetsIn_mem (cells_mem (V := M.carrier)))
    (measureParams_mem (M := M.carrier)))
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hX W θ N hm hN)
  refine ⟨C, B, A, e, X, L, supplies_silver.mono fun W Q ⟨h, he⟩ ↦ ?_,
    (supplies_random M).mono fun W Q he ↦ ?_⟩
  · refine he ▸ preservesLines_silver h fun θ N hm hN ↦ ?_
    rw [finSubsets_eq h cells_mem]
    exact (hp W.carrier hm hN).1
  · exact he ▸ preservesLines_randomTrees fun θ N hm hN ↦ (hp W.carrier hm hN).2

/-- The invariants of the last model. -/
private theorem invariantValues (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q) (hCb : Supplies C GivesBounding)
    {D B A e X : ZFSet.{u}} (hL : letI := M.model
      PartitionQSet.Lines M.carrier D B A e X)
    (hs : Supplies (silverSpec M) (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    (hr : Supplies (randomSpec M) (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    (hCl : Supplies C (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (partitionMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    InvariantValues (M.extend _ hG).carrier true false false false true false true := by
  have := (M.extend _ hG).model
  have hAll : AllPic (partitionMix hT C) := allPic_alternate (supplies_even_isPicIn hT) hC
  have hP := hL.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    alternate_stage (supplies_limitMix (supplies_mix hT hr hs) hr) hCl hγ hK) hG
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_limitMix (supplies_mix hT (supplies_random_givesBounding M)
        supplies_silver_givesBounding) (supplies_random_givesBounding M)) hCb hG)
    (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
      (cofinally_silverMix_left hT h1 (supplies_random_makesMeagre M))))
    (iff_of_true rfl hP)

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_mix (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T)) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCk : Supplies C fun N Q ↦ KeepsEscape N.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (partitionMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier :=
  automorphismsInducedIn_silverMix hCH hT h1 h2 (supplies_random_isPicIn M)
    (supplies_random_keepsEscape M) (supplies_random_separable M) (supplies_random_isPicIn M)
    (supplies_random_keepsEscape M) hC hCk hG

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)`, a partition and no Souslin trees.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withoutTree true true false false false true false true).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  obtain ⟨D, B, A, e, X, hL, hsl, hrl⟩ := exists_lines_mix hCH
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hr := (supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre
  have hDa : Supplies (limitMix (mix (randomSpec M) (silverSpec M) hT) (randomSpec M)) AddsReal :=
    supplies_limitMix (supplies_mix hT hr (supplies_silver_addsSplitting.mono fun _ _ h ↦
      h.addsReal)) hr
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (mix (randomSpec M) (silverSpec M) hT) (randomSpec M))) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) (supplies_even_isPicIn hT) hDa hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((invariantValues hCH hT h1 hR (supplies_treePoset_givesBounding _ _) hL hsl hrl
      (supplies_treePoset_preservesLines _ _ _ _ _ _) hG).cell_withoutTree true
      hc (iff_of_true rfl hp)) hS hQ, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hR
      ((supplies_treePoset_rowPreserving _ _).mono fun _ _ h ↦ h.keepsEscape) hG⟩

/-- **Trivial automorphisms with `𝔡 = ℵ₁ < non(ℳ)`, a partition and a Souslin tree.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁` and `non(ℳ) = ℵ₂`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withTree true true false false false true false true).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  obtain ⟨D, B, A, e, X, hL, hsl, hrl⟩ := exists_lines_mix hCH
  have hs := supplies_random_preservesSouslin M
  have hDs := supplies_limitMix (supplies_mix hT hs supplies_silver_preservesSouslin) hs
  have hC := supplies_random_isPicIn M
  have hAll : AllPic (partitionMix hT (randomSpec M)) :=
    allPic_alternate (supplies_even_isPicIn hT) hC
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (partitionMix hT (randomSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (cofinally_silverMix_left hT h1
    ((supplies_random_makesMeagre M).mono fun _ _ ↦ addsReal_of_makesMeagre))
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨S, hSM, hS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hSG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hs hγ hK H hH S (subset_genericExtension _ hK.one_mem hSM))
      hSM hS _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((invariantValues hCH hT h1 hC (supplies_random_givesBounding M) hL hsl hrl hrl
      hG).cell_withTree true hc
      (iff_of_true rfl hp)) ⟨S, subset_genericExtension _ hG.one_mem hSM, hSG⟩, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hC (supplies_random_keepsEscape M) hG⟩

assert_standard_axioms exists_noTree_partition
assert_standard_axioms exists_tree_partition

end TopologyByExample.TrivialGluing
