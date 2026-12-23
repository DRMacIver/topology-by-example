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
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.TrivialInPowerRows.Ground
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.ThreeIterands
import TopologyByExample.Forcing.SplittingTrees.Branch
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeCover
import TopologyByExample.Forcing.SplittingTrees.Preserving
import TopologyByExample.Forcing.SplittingTrees.Lines
import TopologyByExample.Forcing.TrivialGluing.SilverLines
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse

/-!
# Trivial automorphisms, `𝔡 = non(ℳ) = ℵ₁` and a partition of Cantor space

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and forcing with splitting trees at the even stages, with each of them at a reaching set of
limit stages. All these posets are bounding and row preserving, so `𝔡 = non(ℳ) = ℵ₁` in the last
model, and hence `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`. All iterands have the one-step preservation property for the
lines of a partition of the Cantor space of the ground model into closed sets, so the Cantor space
of the last model is a union of `ℵ₁` pairwise disjoint nonempty closed sets. Each automorphism of
the subsets of `ω` modulo finite sets is induced by a relation with finite rows. If the poset
destroying Souslin trees is used at the odd stages, then there are no Souslin trees. If forcing with
splitting trees is used there, then the Souslin trees of the ground model remain. The collapse of
the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

* `exists_noTree_smallInvariants_partition`: the models without Souslin trees.
* `exists_tree_smallInvariants_partition`: the models with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.TrivialInPowerRows Forcing.Silver Forcing.PartitionTight Forcing.PPointLimit
open Forcing.PartitionForcing Forcing.PartitionForcing.Different Forcing.RowHitting TrivialGluing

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

/-- The iteration of Silver forcing and forcing with splitting trees. The iterand `C` is used
at the odd stages. -/
private noncomputable abbrev splitPairMix (hT : T ∈ M.carrier)
    (C : CSIterSpec M (aleph2In M.carrier)) : CSIterSpec M (aleph2In M.carrier) :=
  silverMix (splitSpec M) (splitSpec M) C hT

/-- A property of the two iterands at the even stages. -/
private theorem supplies_even (hT : T ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h1 : Supplies (splitSpec M) Φ)
    (h2 : Supplies (silverSpec M) Φ) :
    Supplies (limitMix (mix (splitSpec M) (silverSpec M) hT) (splitSpec M)) Φ :=
  supplies_limitMix (supplies_mix hT h1 h2) h1

/-- The iterands at the even stages satisfy the isomorphism condition. -/
private theorem supplies_even_isPicIn (hT : T ∈ M.carrier) :
    Supplies (limitMix (mix (splitSpec M) (silverSpec M) hT) (splitSpec M))
      fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_even (Φ := fun N Q ↦ IsPicIn N.carrier Q) hT supplies_split_isPicIn
    supplies_silver_isPicIn

/-- There are a tower and a family of closed sets whose lines are preserved by Silver forcing and by
forcing with splitting trees. -/
private theorem exists_lines_mix (hCH : CHIn M.carrier) : ∃ C B A e X : ZFSet.{u},
    PartitionQSet.Lines M.carrier C B A e X ∧
      Supplies (silverSpec M) (fun N Q ↦
        PreservesLines N.carrier Q C (Index M.carrier) B X) ∧
      Supplies (splitSpec M) fun N Q ↦
        PreservesLines N.carrier Q C (Index M.carrier) B X := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (pair_mem (b3FinSubsetsIn_mem (cells_mem (V := M.carrier)))
    (lineParams_mem (V := M.carrier)))
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hX W θ N hm hN)
  refine ⟨C, B, A, e, X, L, supplies_silver.mono fun W Q ⟨h, he⟩ ↦ ?_,
    supplies_split.mono fun W Q ⟨h, he⟩ ↦ ?_⟩
  · refine he ▸ preservesLines_silver h fun θ N hm hN ↦ ?_
    rw [finSubsets_eq h cells_mem]
    exact (hp W.carrier hm hN).1
  · exact he ▸ preservesLines_split h fun θ N hm hN ↦ (hp W.carrier hm hN).2

/-- The invariants of the last model. -/
private theorem invariantValues (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    {C : CSIterSpec M (aleph2In M.carrier)} (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCb : Supplies C GivesBounding) (hCr : Supplies C fun N Q ↦ RowPreserving N.carrier Q)
    {D B A e X : ZFSet.{u}} (hL : letI := M.model
      PartitionQSet.Lines M.carrier D B A e X)
    (hs : Supplies (silverSpec M) (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    (hr : Supplies (splitSpec M) (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    (hCl : Supplies C (fun N Q ↦ letI := M.model
      PreservesLines N.carrier Q D (Index M.carrier) B X))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (splitPairMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    InvariantValues (M.extend _ hG).carrier true false false false false false true := by
  have := (M.extend _ hG).model
  have hAll : AllPic (splitPairMix hT C) := allPic_alternate (supplies_even_isPicIn hT) hC
  have hP := hL.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    alternate_stage (supplies_even hT hr hs) hCl hγ hK) hG
  have hrow := supplies_even (Φ := fun N Q ↦ RowPreserving N.carrier Q) hT
    supplies_split_rowPreserving supplies_silver_rowPreserving
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
      alternate_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) hrow hCr hγ hK)
      (ZFSet.mem_insert _ _) hG
  exact .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_even hT supplies_split_givesBounding supplies_silver_givesBounding) hCb hG)
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_mix (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T)) {C : CSIterSpec M (aleph2In M.carrier)}
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCr : Supplies C fun N Q ↦ RowPreserving N.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (splitPairMix hT C) (ZFSet.mem_insert _ _)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier :=
  have hk := (supplies_split_rowPreserving (M := M)).mono fun _ _ h ↦ h.keepsEscape
  automorphismsInducedIn_silverMix_of_catching hCH hT h1 h2 supplies_split_isPicIn hk
    supplies_split_catching supplies_split_isPicIn hk hC (hCr.mono fun _ _ h ↦ h.keepsEscape) hG

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁`, a partition and no Souslin trees.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`,
without Souslin trees and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_smallInvariants_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withoutTree true true false false false false false true).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  obtain ⟨D, B, A, e, X, hL, hsl, hrl⟩ := exists_lines_mix hCH
  have hR := supplies_treePoset_isPicIn (M := M) aleph2In_mem isOrdinal_aleph2In
  have hr := supplies_split_addsReal (M := M)
  have hDa : Supplies (limitMix (mix (splitSpec M) (silverSpec M) hT) (splitSpec M)) AddsReal :=
    supplies_even hT hr (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (mix (splitSpec M) (silverSpec M) hT) (splitSpec M))) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hp, hS, hQ⟩ := souslinFree_spec hCH (hM.large rfl) (supplies_even_isPicIn hT) hDa hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_withoutTree
    ((invariantValues hCH hT hR (supplies_treePoset_givesBounding _ _)
      (supplies_treePoset_rowPreserving _ _) hL hsl hrl
      (supplies_treePoset_preservesLines _ _ _ _ _ _) hG).cell_withoutTree true
      hc (iff_of_true rfl hp)) hS hQ, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hR (supplies_treePoset_rowPreserving _ _) hG⟩

/-- **Trivial automorphisms with `𝔡 = non(ℳ) = ℵ₁`, a partition and a Souslin tree.** A model of
`𝔠 = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, with either value of `2^ℵ₁ > 𝔠`,
with a Souslin tree and without uncountable `Q`-sets, in which Cantor space
is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_smallInvariants_partition (power : Bool) : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  suffices h : ∃ N : CTM.{u}, letI := N.model
      (UniverseProfile.withTree true true false false false false false true).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier by
    cases power
    · obtain ⟨W, h, hc, ha⟩ := h
      exact exists_collapse_automorphismsInduced W rfl h hc ha
    · exact h
  obtain ⟨M, hM, T, hT, h1, h2⟩ := exists_isGround_split.{u}
  have hCH := hM.ch
  obtain ⟨D, B, A, e, X, hL, hsl, hrl⟩ := exists_lines_mix hCH
  have hs := supplies_split_preservesSouslin (M := M)
  have hDs := supplies_even hT hs supplies_silver_preservesSouslin
  have hC := supplies_split_isPicIn (M := M)
  have hAll : AllPic (splitPairMix hT (splitSpec M)) :=
    allPic_alternate (supplies_even_isPicIn hT) hC
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (splitPairMix hT (splitSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG
    (cofinally_silverMix_left hT h1 supplies_split_addsReal)
  have hp := hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨S, hSM, hS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hSG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage hDs hs hγ hK H hH S (subset_genericExtension _ hK.one_mem hSM))
      hSM hS _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, UniverseProfile.holds_of_power
    ((invariantValues hCH hT hC supplies_split_givesBounding supplies_split_rowPreserving
      hL hsl hrl hrl hG).cell_withTree true hc
      (iff_of_true rfl hp)) ⟨S, subset_genericExtension _ hG.one_mem hSM, hSG⟩, hc,
    automorphismsInducedIn_mix hCH hT h1 h2 hC supplies_split_rowPreserving hG⟩

assert_standard_axioms exists_noTree_smallInvariants_partition
assert_standard_axioms exists_tree_smallInvariants_partition

end TopologyByExample.SplittingTrees
