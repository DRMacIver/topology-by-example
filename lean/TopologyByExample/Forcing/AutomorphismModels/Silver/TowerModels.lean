/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
public import TopologyByExample.Forcing.BranchingTower.Stages
public import TopologyByExample.Forcing.ReachingStages
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.BranchingTower.Tower

/-!
# An uncountable `Q`-set over a branching tower with random and Silver reals

Over a model of the axiom of constructibility we iterate the coding posets of a branching tower and
the posets destroying partitions into closed sets. At the stages without a task we use random
forcing on a reaching set of stages and Silver forcing on its complement, and, if there are to be no
Souslin trees, also the Souslin trees given by the bookkeeping. In the last model
`𝔡 = ℵ₁ < non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, there is an uncountable `Q`-set, and Cantor space is not a union
of `ℵ₁` disjoint nonempty closed sets. All iterands preserve the rows used for escaping pairs. At
the stages of uncountable cofinality the iterand is random forcing or Silver forcing.

* `Prepared`: the properties of the iteration which are used to show that all automorphisms of the
  subsets of `ω` modulo finite sets are induced by functions.
* `exists_prepared_qSet_noPartition_uniformity`: the models, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing PartitionForcing.Different BoundedQSet
open TrivialInPowerRows MillerReflect Silver

variable {M : CTM.{u}}

/-- An iteration of length `ω₂` over a model of CH whose iterands satisfy the isomorphism condition
and preserve the rows used for escaping pairs, with Silver forcing at the stages of uncountable
cofinality in one reaching set and separable iterands at those in another. -/
structure Prepared (S : CSIterSpec M (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (last S) G) : Prop where
  /-- All iterands satisfy the isomorphism condition. -/
  pic : AllPic S
  /-- The ground model satisfies the continuum hypothesis. -/
  ch : CHIn M.carrier
  /-- All iterands preserve the rows used for escaping pairs. -/
  escape : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK)
  /-- The stages with Silver forcing and with separable iterands. -/
  stages : ∃ U U', Reaching M.carrier U ∧ Reaching M.carrier U' ∧
    (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U → CountablyBounded (M.extend _ hG).carrier ξ →
      ∃ h : M.carrier ⊆ (At hξ hG).carrier,
        (csIterStageQ M S hξ).eval (part_generic hξ hG) = Silver.silver h) ∧
    ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ U' → CountablyBounded (M.extend _ hG).carrier ξ →
      Separable (At hξ hG) ((csIterStageQ M S hξ).eval (part_generic hξ hG))

/-- A reaching set contains arbitrarily large limit stages. -/
private theorem exists_limit {U α : ZFSet.{u}} (hU : Reaching M.carrier U)
    (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ U ∧ IsLimitOrdinal β := by
  have hP : TrivialAutomorphisms.ClosureTest M.carrier (fun i y ↦ i ∈ y) :=
    ⟨by zfdef, fun x hx ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ hx, ZFSet.mem_insert _ _,
      ZFSet.mem_insert _ _⟩, fun x _ y _ z hz hyz h ↦
        (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
  obtain ⟨β, hβ, hβU, hαβ, hb, -⟩ := hU.exists_above hP hα
  exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hαβ, hβU,
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hβ) (trans aleph2In_mem hβ) hb⟩

section Iteration

variable {b T P : ZFSet.{u}} (D : Ground M.carrier) (hb : b ∈ M.carrier)
  (hT : T ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)}

/-- At the limit stages the iteration agrees with the mixture of random and Silver forcing. -/
private theorem sameStage_limit (hB : IsBookkeeping M b) (hBe : SplitsFreeStages M b)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (randomSilver hT) β)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β) :
    SameStage (withTasks D hb R) (randomSilver hT) β := by
  have h := hBe.even β (mem_evens_of_isLimitOrdinal hβ hl) hβ
  exact (SameStage.mix_right _ fun hs ↦
    ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl).trans (hRs β hβ h)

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
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : IsLimitOrdinal ξ :=
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
  refine ⟨⟨hAll, hCH, fun γ hγ K hK ↦ withTasks_keepsEscape D hb hR hRk hP hsep hγ hK,
    _, _, h2, h1, fun ξ hξ hξT h ↦ ?_, fun ξ hξ hξT h ↦ ?_⟩,
    hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  · exact ((sameStage_limit D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_right _ (ZFSet.mem_sdiff.mp hξT).2)).stage supplies_niceSilver hξ _
  · exact ((sameStage_limit D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_left _ hξT)).stage (supplies_random_separable M) hξ _
  · obtain ⟨β, hβ, hαβ, hβT, hβl⟩ := exists_limit h1 hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((sameStage_limit D hb hT hB hBe hRs hβ hβl).trans
      (.mix_left _ hβT)).stage (supplies_random_makesMeagre M) hβ hK⟩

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
