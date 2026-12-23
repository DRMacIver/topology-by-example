/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedMix
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.SplitSilver
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ReachingStages
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeCover

/-!
# Trivial automorphisms with an uncountable `Q`-set and `𝔡 = non(ℳ) = ℵ₁`

Over a model of the axiom of constructibility we iterate the forcings with one-sided codes and the
forcings destroying partitions into closed sets. At the stages without a task we use forcing with
splitting trees on a reaching set of stages and Silver forcing on its complement, and, if there are
to be no Souslin trees, also the Souslin trees given by the bookkeeping. All iterands are bounding
and row preserving. So in the last model `𝔡 = non(ℳ) = ℵ₁`, while `𝔠 = 2^ℵ₁ = ℵ₂`. There is an
uncountable `Q`-set, Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets, and each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows.

* `exists_qSet_smallInvariants_automorphismsInduced`: the models, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing PartitionForcing.Different BoundedQSet
open TrivialInPowerRows MillerReflect Silver OneSidedCoding SplittingTrees
open RowHitting (RowPreserving)

section Iteration

variable {M : CTM.{u}} {b T : ZFSet.{u}} (D : BoundedQSet.Ground M.carrier) (hb : b ∈ M.carrier)
  (hT : T ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)}

/-- At the limit stages the iteration agrees with the mixture of splitting trees and Silver
forcing. -/
private theorem sameStage_oneSided (hB : IsBookkeeping M b) (hBe : SplitsFreeStages M b)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (splitSilver hT) β)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β) :
    SameStage (withOneSided D hb R) (splitSilver hT) β := by
  have h := hBe.even β (mem_evens_of_isLimitOrdinal hβ hl) hβ
  exact (SameStage.mix_right _ fun hs ↦
    ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl).trans (hRs β hβ h)

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_oneSided (hCH : CHIn M.carrier) (hB : IsBookkeeping M b)
    (hBe : SplitsFreeStages M b) (h1 : Reaching M.carrier T)
    (h2 : Reaching M.carrier (aleph2In M.carrier \ T)) (hR : IsBackdrop R)
    (hRr : Supplies R fun N Q ↦ RowPreserving N.carrier Q)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (splitSilver hT) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withOneSided D hb R)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : IsLimitOrdinal ξ :=
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
  refine automorphismsInducedIn_of_silver_of_catching (allPic_withOneSided D hb hR) hCH
    (fun γ hγ K hK ↦ (withOneSided_rowPreserving D hb hRr hγ hK).keepsEscape) hG h2 h1
    (fun ξ hξ hξT h ↦ ?_) fun ξ hξ hξT h ↦ ?_
  · exact ((sameStage_oneSided D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_right _ (ZFSet.mem_sdiff.mp hξT).2)).stage supplies_niceSilver hξ _
  · exact ((sameStage_oneSided D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_left _ hξT)).stage supplies_niceSplit_catching hξ _

/-- The profile of the last model. -/
private theorem holds_oneSided {sh : Bool} (hGCH : GCHIn M.carrier) (hB : IsBookkeeping M b)
    (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅) (hR : IsBackdrop R)
    (hRr : Supplies R fun N Q ↦ RowPreserving N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withOneSided D hb R)) G)
    (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (UniverseProfile.withQSet true false false false false false false sh).Holds
      (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hCH := gchIn_implies_chIn hGCH
  have hAll := allPic_withOneSided D hb hR
  have hprop := hAll.proper
  have hcc := hAll.aleph2CC hCH
  have hPs := small_withOneSided D hb hR hCH
  have hst := tasksOccur_withOneSided D hb (T := R) hB.1 hB.2
  have ha := avoiding_of_tasksOccur D hb hprop hcc hPs hB.1 hst hG
  have hQ := existsQSetIn_of_tasksOccur D hb hD
    (fun β hβ K hK _ hf ↦ (bounding_withOneSided D hb hR hβ hK).dominated hf) hprop hcc hPs hB.1
    hst hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem ha.not_ch
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier := ⟨h2, hAll.continuum_le hCH hG⟩
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    (bounding_withOneSided D hb hR (ZFSet.mem_insert _ _) hG).dominatingNumberEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
        (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ withOneSided_rowPreserving D hb hRr hγ hK) (ZFSet.mem_insert _ _) hG
  exact ⟨(InvariantValues.of_dominating hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
        (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) hTr, hc⟩

end Iteration

/-- **Trivial automorphisms with an uncountable `Q`-set and `𝔡 = non(ℳ) = ℵ₁`.** A model of
`𝔠 = 2^ℵ₁ = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` and an uncountable `Q`-set, in which Cantor
space is not a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. The argument says whether there
are no Souslin trees. -/
theorem exists_qSet_smallInvariants_automorphismsInduced (sh : Bool) : ∃ N : CTM.{u},
    letI := N.model
    (UniverseProfile.withQSet true false false false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hB, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : BoundedQSet.Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hR := isBackdrop_splitSilver hT
  have hRr := splitSilver_rowPreserving hT
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := exists_generic M (last (withOneSided D hb (splitSilver hT)))
      (ForcingPoset.one_mem_P _)
    obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
    have hS := souslin_iteration_of_step (allPic_withOneSided D hb hR).proper
      (fun γ hγ K hK H hH hTK ↦ withOneSided_stage D hb (supplies_task_preservesSouslin D hb)
        (splitSilver_preservesSouslin hT) hγ hK H hH W (subset_genericExtension _ hK.one_mem hW)
          hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
    have hE : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
      ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩
    obtain ⟨hp, hc⟩ := holds_oneSided (sh := false) D hb hGCH hB C hR hRr hG (by simp [hE])
    exact ⟨_, hp, hc, automorphismsInducedIn_oneSided D hb hT hCH hB hBe h1 h2 hR hRr
      (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hG⟩
  | true =>
    have hR' := hR.withTrees hb hk
    have hRr' : Supplies (withTrees hb hk (splitSilver hT)) fun N Q ↦ RowPreserving N.carrier Q :=
      supplies_withTrees hb hk (AvoidCoding.supplies_tree_rowPreserving hb hk) hRr
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (withOneSided D hb (withTrees hb hk (splitSilver hT)))) (ForcingPoset.one_mem_P _)
    have hE := no_souslinTree_withOneSided D hb hk hR hkf hCH hB.1 hB.2 hG
    obtain ⟨hp, hc⟩ := holds_oneSided (sh := true) D hb hGCH hB C hR' hRr' hG (by simp [hE])
    exact ⟨_, hp, hc, automorphismsInducedIn_oneSided D hb hT hCH hB hBe h1 h2 hR' hRr'
      (fun _ hβ h ↦ sameStage_withTrees hb hk hB hβ h) hG⟩

assert_standard_axioms exists_qSet_smallInvariants_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
