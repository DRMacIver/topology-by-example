/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.SilverModels.DecisiveStep
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Uncountable `Q`-sets from coding posets, and Silver forcing

The iteration of coding posets with Miller forcing gives a model with an uncountable `Q`-set and
`𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. Finitely decisive posets have the one-step property for the systems
of tests which are used in the proof. So we can alternate Miller forcing with Silver forcing at the
stages without a task. The profile does not change, and every family of `ℵ₁` infinite sets of
natural numbers is split by one set. So `𝔯 = 𝔠 = ℵ₂`.

The proof of the profile repeats the one in `Forcing/JointProfiles/CreatureQSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation Silver
open PartitionForcing hiding stagePoset

namespace RandomGuess

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-- Finitely decisive posets have the one-step property for the systems of the ground model. -/
theorem steps_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V] {ι r O J p₀ : ZFSet.{u}}
    {U : ZFSet.{u} → Set ℕ} (h : IsGround V ι r U) (hm : ∀ T ∈ IsGround.systems V U, T.Merges O J)
    {N : CTM.{u}} {Q : ForcingPoset N.carrier} (hQ : FinitelyDecisive N.carrier Q) :
    SystemSteps V U O J p₀ N Q := by
  intro hVN T hT z hz
  have hI := h.isIn hT
  have hI' : T.IsIn N.carrier := ⟨hVN hI.A, hVN hI.W, hVN hI.bad, hVN hI.B, hVN hI.U, hVN hI.hit,
    hVN hI.X, hVN hI.K⟩
  refine @oneStep_of_finitelyDecisive _ _ _ _ _ z hQ hI' (hm T hT) fun {θ K} hK hzK ↦ ?_
  obtain ⟨⟨h1, h2, -, -⟩, h4, -⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2, h4⟩

variable (D : CodingGround M)

/-- Silver forcing can be used together with coding posets. -/
theorem companion_silver : D.Companion (niceSilver M) where
  pic := supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h
  steps := supplies_niceSilver_finitelyDecisive.mono fun _ _ ↦
    steps_finitelyDecisive D.ground D.merges
  small := niceSilver_small

variable {D} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- Two companions of the coding posets can alternate. -/
theorem companion_alternate (hA : D.Companion A) (hB : D.Companion B) :
    D.Companion (alternate A B) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  steps := CreatureTower.supplies_mix _ hA.steps hB.steps
  small γ P hcc hs := by
    by_cases h : γ ∈ evens (aleph2In M.carrier)
    · simp only [alternate, mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [alternate, mix, ite_eq_right h]
      exact hB.small γ P hcc hs

/-- Souslin trees can be used together with a companion of the coding posets. -/
theorem companion_withTrees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) (hA : D.Companion A) :
    D.Companion (withTrees hb hk A) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hA.pic
  steps := supplies_withTrees hb hk (supplies_tree_steps D.ground hk hb) hA.steps
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact hA.small γ P hcc hs

/-- At a stage with the empty set as its value the coding posets are not used. -/
theorem sameStage_withCodes (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) : SameStage (D.spec hb A) A β :=
  .mix_right _ fun hs ↦ ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl

end RandomGuess

variable (sh : Bool)

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔯`, with the profile.** The
model is an iteration of coding posets, of Miller forcing alternating with Silver forcing, and of
Souslin trees. No family of `ℵ₁` infinite sets of natural numbers is unsplit. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_coding_silver :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier ∧
      ¬ MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨hbf, hbs⟩ := id hB
  have hf := isFunction_of_isFunc hbf
  have hR := RandomGuess.companion_alternate (RandomGuess.companion_miller D)
    (RandomGuess.companion_silver D)
  obtain ⟨T, hT, h, hcof⟩ : ∃ T, D.Companion T ∧ (∀ G
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)) ∧
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (D.spec hb T) (alternate (millerIterSpec M) (niceSilver M)) β := by
    cases sh
    · refine ⟨_, hR, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM (hR.allPic D.ground hb) (fun γ hγ K hK ↦ ?_) hG)),
        fun β hβ h ↦ RandomGuess.sameStage_withCodes hb hB hβ h⟩
      have hc := RandomGuess.CodingGround.catching hb hR (ZFSet.mem_insert_of_mem _ hγ) hK
      by_cases hs : γ ∈ tasks M b
      · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (RandomGuess.supplies_code D.ground hb) hγ hs hK
        exact (congrArg (PreservesSouslin _) he).mpr
          (RandomGuess.preservesSouslin_codePoset D.ground hN hY hc)
      · exact mix_of_notMem _ (CreatureTower.supplies_mix _
          (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N)
          supplies_niceSilver_preservesSouslin) hγ hs hK
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := RandomGuess.companion_withTrees hb hk hR
      refine ⟨_, hT, fun G hG ↦ iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf
        (hT.allPic D.ground hb) hCH (hT.small_conditions D.ground hb hCH)
        (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG),
        fun β hβ h ↦ (RandomGuess.sameStage_withCodes hb hB hβ h).trans
          (sameStage_withTrees hb hk hB hβ h)⟩
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
      have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
      refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [RandomGuess.withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
          rfl)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have htree := h G hG
  obtain ⟨hm, hr⟩ := hfree.cofinally hcof
  have hAll := hT.allPic D.ground hb
  have hd := hAll.not_dominating hCH hG (hm _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := RandomGuess.CodingGround.last_model hb hT (hM.gch rfl)
    hbf hbs hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, D, b, hb, T, G, hG, hM, hB, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd),
    hAll.not_millerReaping hCH hG (hr _ supplies_niceSilver_addsSplitting)⟩
  constructor <;> simp [withQSet, withTree, *]

namespace UniverseProfile

/-- The profiles with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with
`𝔯 = 𝔠 = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_not_millerReaping : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, -, -, -, hc, h, hr⟩ := exists_qSet_coding_silver.{u} sh
  exact ⟨_, h, hc, hr⟩

assert_standard_axioms exists_qSet_coding_not_millerReaping

end UniverseProfile

end TopologyByExample.Forcing
