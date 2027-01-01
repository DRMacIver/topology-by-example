/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
public import TopologyByExample.Forcing.BoundedQSet.Avoid
public import TopologyByExample.Forcing.BranchingTower.Stages
public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.SilverModels.LimitSchedule
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BranchingTower.Tower
import TopologyByExample.Forcing.Combinatorics.TowerOfCH

/-!
# An uncountable `Q`-set over a branching tower with random and Silver reals

Over a model of the axiom of constructibility we iterate the coding posets of a branching tower and
the posets destroying partitions into closed sets. At the stages without a task we use random
forcing on a reaching set of stages and Silver forcing on its complement, and, if there are to be no
Souslin trees, also the Souslin trees given by the bookkeeping. In the last model
`𝔡 = ℵ₁ < non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, there is an uncountable `Q`-set, and Cantor space is not a union
of `ℵ₁` disjoint nonempty closed sets. All iterands preserve the rows used for escaping pairs. At
the stages of uncountable cofinality the iterand is random forcing or Silver forcing.

* `exists_prepared_qSet_noPartition_uniformity`: the models, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing PartitionForcing.Different BoundedQSet
open TrivialInPowerRows MillerReflect Silver

variable {M : CTM.{u}}

section Iteration

variable {b T P : ZFSet.{u}} (D : Ground M.carrier) (hb : b ∈ M.carrier)
  (hT : T ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration is prepared, and `non(ℳ) > ℵ₁` in its last model. -/
private theorem prepared (hCH : CHIn M.carrier) (hB : IsBookkeeping M b)
    (hBe : SplitsFreeStages M b) (h1 : Reaching M.carrier T)
    (h2 : Reaching M.carrier (aleph2In M.carrier \ T))
    (hP : P ∈ M.carrier) (hsep : Separated (aleph1In M.carrier) D.A P) (hR : IsBackdrop R)
    (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (randomSilver hT) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withTasks D hb R)) G) :
    Prepared (withTasks D hb R) hG ∧ ¬MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  have hAll := hR.allPic D hb
  have hlim : SameOnLimits (withTasks D hb R) (randomSilver hT) :=
    hBe.sameOnLimits fun β hβ ht ↦ (sameStage_tasks hb hB hβ ht).trans (hRs β hβ ht)
  exact ⟨Prepared.of_limits hAll hCH
    (fun _ hγ _ hK ↦ withTasks_keepsEscape D hb hR hRk hP hsep hγ hK)
    hG h1 h2 hlim ((supplies_random_separable M).mono fun _ _ h ↦ h.catching),
    hAll.not_meagreUniformity hCH hG (hlim.cofinally_left h1 (supplies_random_makesMeagre M))⟩

end Iteration

/-- **An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)` in the last model of a prepared iteration.**
There are models with and without Souslin trees; in both `𝔠 = 2^ℵ₁ = ℵ₂` and Cantor space is not a
union of `ℵ₁` disjoint nonempty closed sets. -/
theorem exists_prepared_qSet_noPartition_uniformity (sh : Bool) :
    ∃ (M : CTM.{u}) (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (last S) G), Prepared S hG ∧
        (UniverseProfile.withQSet true false false false true false false sh).Holds
          (M.extend _ hG).carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hB, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨B, A, e, P, C, hP, hsep⟩ := exists_branchingTower hCH
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hR := isBackdrop_randomSilver hT
  have hRk := randomSilver_keepsEscape hT
  have key {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsBackdrop R)
      (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q)
      (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (randomSilver hT) β)
      {G : Set ZFSet.{u}} (hG : IsGeneric (last (withTasks D hb R)) G)
      (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
      Prepared (withTasks D hb R) hG ∧
        (UniverseProfile.withQSet true false false false true false false sh).Holds
          (M.extend _ hG).carrier := by
    obtain ⟨hprep, hn⟩ := prepared D hb hT hCH hB hBe h1 h2 hP hsep hR hRk hRs hG
    obtain ⟨hQ, ha, hc, hp, hd⟩ := hR.last_model D hb C hGCH hB.1 hB.2 hG
    have := (M.extend _ hG).model
    have h0 := continuumEqAleph2In_implies_not_chIn hc
    have hbo := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
    have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
    have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
    have hBo := not_borelIn_of_boundingNumberEqAleph1In hbo
    have hPa := not_closedPartitionIn_of_avoiding ha
    refine ⟨hprep, UniverseProfile.holds_withQSet ?_ hTr hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbo)⟩
    constructor <;> simp [UniverseProfile.withQSet, UniverseProfile.withTree, *]
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := exists_generic M (last (withTasks D hb (randomSilver hT)))
      (ForcingPoset.one_mem_P _)
    obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
    have hS := souslin_iteration_of_step (hR.allPic D hb).proper (fun γ hγ K hK H hH hTK ↦
      withTasks_stage D hb (supplies_task_preservesSouslin D hb) (randomSilver_preservesSouslin hT)
        hγ hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _
          (ZFSet.mem_insert _ _) G hG
    have hE : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
      ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩
    exact ⟨M, _, G, hG, key hR hRk (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hG (by simp [hE])⟩
  | true =>
    have hR' := hR.withTrees hb hk
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (withTasks D hb (withTrees hb hk (randomSilver hT))))
      (ForcingPoset.one_mem_P _)
    have hE := hR.no_souslinTree hb hk D hkf hCH hB.1 hB.2 hG
    exact ⟨M, _, G, hG, key hR' (withTrees_keepsEscape hb hk hRk)
      (fun _ hβ h ↦ sameStage_withTrees hb hk hB hβ h) hG (by simp [hE])⟩

end TopologyByExample.Forcing.BranchingTower
