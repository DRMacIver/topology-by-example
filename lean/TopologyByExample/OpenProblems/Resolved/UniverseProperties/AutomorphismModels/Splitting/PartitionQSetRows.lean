/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.SplitSilver
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.OneSidedCodes
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ReachingStages
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeCover
import TopologyByExample.Forcing.SplittingTrees.Lines
import TopologyByExample.Forcing.TrivialGluing.SilverLines
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees

/-!
# Trivial automorphisms with an uncountable `Q`-set and a partition of Cantor space

Over a model of the axiom of constructibility we iterate the forcings with one-sided codes. At the
stages without a set to be coded we use forcing with splitting trees on a reaching set of stages and
Silver forcing on its complement, and, if there are to be no Souslin trees, also the Souslin trees
given by the bookkeeping. All iterands are bounding and row preserving and preserve the lines of a
partition of the Cantor space of the ground model into `ℵ₁` closed sets. So in the last model
`𝔡 = non(ℳ) = ℵ₁`, while `𝔠 = 2^ℵ₁ = ℵ₂`. There is an uncountable `Q`-set, Cantor space is a union
of `ℵ₁` disjoint nonempty closed sets, and each automorphism of the subsets of `ω` modulo finite
sets is induced by a relation with finite rows.

* `exists_qSet_partition_automorphismsInduced`: the models, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionForcing.Different
open Forcing.BoundedQSet Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.Silver
open Forcing.OneSidedCoding Forcing.PartitionTight Forcing.PPointLimit TrivialGluing
open Forcing.RowHitting (RowPreserving)
open Forcing.PartitionForcing (finite_mem)
open Forcing.PartitionPromise (isFiniteIn_of_finite)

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

/-- There are a tower and a family of closed sets whose lines are preserved by splitting trees and
by Silver forcing. -/
private theorem exists_lines_splitSilver {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ C B A e X : ZFSet.{u}, PartitionQSet.Lines M.carrier C B A e X ∧
      ∀ {T : ZFSet.{u}} (hT : T ∈ M.carrier), Supplies (splitSilver hT) fun N Q ↦
        PreservesLines N.carrier Q C (Index M.carrier) B X := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (pair_mem (b3FinSubsetsIn_mem (cells_mem (V := M.carrier)))
    (lineParams_mem (V := M.carrier)))
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N : ZFSet.{u}} (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hX W θ N hm hN)
  refine ⟨C, B, A, e, X, L, fun hT ↦ Forcing.CreatureTower.supplies_mix
    (Φ := fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) B X) hT
    (supplies_niceSplit.mono fun W Q ⟨h, he⟩ ↦ ?_)
    (supplies_niceSilver.mono fun W Q ⟨h, he⟩ ↦ ?_)⟩
  · exact he ▸ preservesLines_split h fun θ N hm hN ↦ (hp W.carrier hm hN).2
  · refine he ▸ preservesLines_silver h fun θ N hm hN ↦ ?_
    rw [finSubsets_eq h cells_mem]
    exact (hp W.carrier hm hN).1

section Iteration

variable {M : CTM.{u}} {b T : ZFSet.{u}} (D : BoundedQSet.Ground M.carrier) (hb : b ∈ M.carrier)
  (hT : T ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)}

/-- At the limit stages the iteration agrees with the mixture of splitting trees and Silver
forcing. -/
private theorem sameStage_codes (hB : IsBookkeeping M b) (hBe : SplitsFreeStages M b)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (splitSilver hT) β)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hl : IsLimitOrdinal β) :
    SameStage (withOneSidedCodes D hb R) (splitSilver hT) β := by
  have h := hBe.even β (mem_evens_of_isLimitOrdinal hβ hl) hβ
  exact (SameStage.mix_right _ fun hs ↦ ZFSet.notMem_empty _
    ((PartitionQSet.mem_codes (isFunction_of_isFunc hB.1) hβ h).mp hs).1).trans (hRs β hβ h)

/-- The automorphisms in the last model. -/
private theorem automorphismsInducedIn_codes (hCH : CHIn M.carrier) (hB : IsBookkeeping M b)
    (hBe : SplitsFreeStages M b) (h1 : Reaching M.carrier T)
    (h2 : Reaching M.carrier (aleph2In M.carrier \ T)) (hR : IsBackdrop R)
    (hRr : Supplies R fun N Q ↦ RowPreserving N.carrier Q)
    (hRs : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage R (splitSilver hT) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withOneSidedCodes D hb R)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : IsLimitOrdinal ξ :=
    isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h
  refine automorphismsInducedIn_of_silver_of_catching (allPic_withOneSidedCodes D hb hR) hCH
    (fun γ hγ K hK ↦ (withOneSidedCodes_rowPreserving D hb hRr hγ hK).keepsEscape) hG h2 h1
    (fun ξ hξ hξT h ↦ ?_) fun ξ hξ hξT h ↦ ?_
  · exact ((sameStage_codes D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_right _ (ZFSet.mem_sdiff.mp hξT).2)).stage supplies_niceSilver hξ _
  · exact ((sameStage_codes D hb hT hB hBe hRs hξ (hl hξ h)).trans
      (.mix_left _ hξT)).stage supplies_niceSplit_catching hξ _

/-- The profile of the last model. -/
private theorem holds_codes {sh : Bool} {C X : ZFSet.{u}} (hGCH : GCHIn M.carrier)
    (hB : IsBookkeeping M b) (L : PartitionQSet.Lines M.carrier C D.B D.A D.e X)
    (hR : IsBackdrop R) (hRr : Supplies R fun N Q ↦ RowPreserving N.carrier Q)
    (hRL : Supplies R fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) D.B X)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (withOneSidedCodes D hb R)) G)
    (hTr : sh ↔ ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (UniverseProfile.withQSet true false false false false false true sh).Holds
      (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier := by
  have := (M.extend _ hG).model
  have hCH := gchIn_implies_chIn hGCH
  have hAll := allPic_withOneSidedCodes D hb hR
  have hprop := hAll.proper
  have hQ := existsQSetIn_of_codesOccur D hb L.setting
    (fun β hβ K hK _ hf ↦ (bounding_withOneSidedCodes D hb hR hβ hK).dominated hf) hprop
    (hAll.aleph2CC hCH) (small_withOneSidedCodes D hb hR hCH) hB.1
    (codesOccur_withOneSidedCodes D hb hB.1 hB.2) hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
        hAll.continuum_le hCH hG⟩
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    (bounding_withOneSidedCodes D hb hR (ZFSet.mem_insert _ _) hG).dominatingNumberEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
        (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ withOneSidedCodes_rowPreserving D hb hRr hγ hK) (ZFSet.mem_insert _ _) hG
  have hP := L.closedPartitionIn hprop (fun _ hγ _ hK ↦
    withOneSidedCodes_preservesLines D hb L.params (isFunction_of_isFunc hB.1) hRL hγ hK) hG
  exact ⟨(InvariantValues.of_dominating hd (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_true rfl hP)).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
        (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) hTr, hc⟩

end Iteration

/-- **Trivial automorphisms with an uncountable `Q`-set and a partition.** A model of
`𝔠 = 2^ℵ₁ = ℵ₂` with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` and an uncountable `Q`-set, in which Cantor
space is a union of `ℵ₁` disjoint nonempty closed sets and each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows. The argument says whether there
are no Souslin trees. -/
theorem exists_qSet_partition_automorphismsInduced (sh : Bool) : ∃ N : CTM.{u},
    letI := N.model
    (UniverseProfile.withQSet true false false false false false true sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hB, hBe⟩ := exists_splitsFreeStages hGCH
  obtain ⟨C, B, A, e, X, L, hL'⟩ := exists_lines_splitSilver hCH
  obtain ⟨T, hT, h1, h2⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : BoundedQSet.Ground M.carrier :=
    ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  have hR := isBackdrop_splitSilver hT
  have hRr := splitSilver_rowPreserving hT
  have hRL := hL' hT
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := exists_generic M (last (withOneSidedCodes D hb (splitSilver hT)))
      (ForcingPoset.one_mem_P _)
    obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
    have hS := souslin_iteration_of_step (allPic_withOneSidedCodes D hb hR).proper
      (fun γ hγ K hK H hH hTK ↦ withOneSidedCodes_stage D hb (supplies_task_preservesSouslin D hb)
        (splitSilver_preservesSouslin hT) hγ hK H hH W (subset_genericExtension _ hK.one_mem hW)
          hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
    have hE : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
      ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩
    obtain ⟨hp, hc⟩ := holds_codes (sh := false) D hb hGCH hB L hR hRr hRL hG (by simp [hE])
    exact ⟨_, hp, hc, automorphismsInducedIn_codes D hb hT hCH hB hBe h1 h2 hR hRr
      (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hG⟩
  | true =>
    have hR' := hR.withTrees hb hk
    have hRr' : Supplies (withTrees hb hk (splitSilver hT)) fun N Q ↦ RowPreserving N.carrier Q :=
      supplies_withTrees hb hk (AvoidCoding.supplies_tree_rowPreserving hb hk) hRr
    have hRL' := supplies_withTrees hb hk
      (PartitionQSet.supplies_tree_preservesLines M hk hb C (Index M.carrier) B X) hRL
    obtain ⟨G, hG, -⟩ := exists_generic M
      (last (withOneSidedCodes D hb (withTrees hb hk (splitSilver hT)))) (ForcingPoset.one_mem_P _)
    have hE := no_souslinTree_withOneSidedCodes D hb hk hR hkf hCH hB.1 hB.2 hG
    obtain ⟨hp, hc⟩ := holds_codes (sh := true) D hb hGCH hB L hR' hRr' hRL' hG (by simp [hE])
    exact ⟨_, hp, hc, automorphismsInducedIn_codes D hb hT hCH hB hBe h1 h2 hR' hRr'
      (fun _ hβ h ↦ sameStage_withTrees hb hk hB hβ h) hG⟩

assert_standard_axioms exists_qSet_partition_automorphismsInduced

end TopologyByExample.SplittingTrees
