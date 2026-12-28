/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Delayed
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Gaps
import TopologyByExample.Forcing.CreatureTower.Model
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.OneBoundTower
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Partition

/-!
# Free sequences with Borel's conjecture, a Q-set and a large splitting number

In each block reserve the first five stages for the compactness
principles and use the subsequent odd stages for Mathias forcing over
the tower. Splitting tasks at the intervening unreserved even stages
can then read the previous coordinate. All other stages are totally
proper, so that they leave selectivity and localisation intact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation CompactPoints StageReflect CreatureTower
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}} {T : CSIterSpec M (aleph2In M.carrier)}

/-- Fillers localise for all bounds, including those obtained from a tower. -/
theorem IsFiller.towerPartner (hT : IsFiller T) : SplittingAlong.IsPartner T where
  pic := hT.pic
  small := hT.small
  localizes _ β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (hT.suppliesSlalom β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _

/-- Scheduling the tower on the unreserved odd stages. -/
theorem IsFiller.runsTower (hT : IsFiller T) {D : Params M.carrier} (F : SplittingAlong D)
    (hb : b ∈ M.carrier) (hf : FollowsTower M (towerStages M) b) :
    RunsTower (mix (towerSpec M towerStages_mem) (F.oddSpec hb T) towerStages_mem)
      (towerStages M) (towerStages M) := by
  refine hf.runsTower hb towerStages_mem hT.towerPartner (supplies_towerSpec_isPicIn _)
    (fun _ _ hcc hs ↦ towerSpec_small _ hcc hs) ?_ ?_
  · refine (usesSteps_towerSpec towerStages_mem ((hT.towerPartner.pic_odd hb).mono
      fun _ _ h ↦ IsPicIn.proper h)).of_gaps
        (fun _ hγ ↦ towerStages_cofinal (isOrdinal_aleph2In.isTransitive _ hγ)) ?_
    intro β hβ hn h K hK
    have ht : β ∉ tasks M b := fun ht ↦
      let ⟨ξ, hξ, he⟩ := hf.pred β hβ hn ht
      h ξ hξ he
    exact (SameStage.stage (.trans (.mix_right _ hn) (.mix_right _ ht))
      hT.total hβ hK).hasMasters.noNew
  · intro α hα
    obtain ⟨β, hβ, hmem, h⟩ := towerStages_cofinal (M := M) (fun _ hx ↦ hx)
      isLimitOrdinal_aleph2In.2.2 α hα
    exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ h, hmem⟩

/-- A model of Borel's conjecture with an uncountable `Q`-set, no Souslin trees,
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟`, free sequences for splitting far relations, and points for
sequentially compact families. -/
theorem exists_qSet_borel_points :
    ∃ N : CTM.{u}, (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B⟩ := FarRelationRows.exists_book M hD
  obtain ⟨b, hb, hf, hlate, hfree⟩ := exists_delayed hGCH
  obtain ⟨D, ⟨F⟩⟩ := exists_splittingAlong M hGCH
  let T := reserved B (smallTreeSpec M)
  let S := mix (towerSpec M towerStages_mem) (F.oddSpec hb T) towerStages_mem
  have hS : RunsTower S (towerStages M) (towerStages M) :=
    (isFiller_reserved isFiller_smallTree).runsTower F hb hf
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hu : UsesPoints B S := by
    refine usesPoints_of_reserved isFiller_smallTree fun β hn ↦
      (SameStage.mix_right _ ?_).trans (.mix_right _ ?_)
    · exact fun h ↦ hn (isFree_of_mem_towerStages h)
    · intro h
      obtain ⟨-, x, -, hx, -⟩ := ZFSet.mem_sep.mp h
      exact hn (hfree _ _ hx)
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hS.allPic hCH
    (fun Φ hΦ α hα ↦ by
      obtain ⟨β, hβ, hαβ, ho, hx⟩ := hlate ∅ small_empty α hα
      have ht := fun h ↦ ((mem_tasks hf.func hβ hx).mp h).1 rfl
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ SameStage.stage
        (.trans (.mix_right _ ho) (.trans (.mix_right _ ht) (sameStage_reserved (hfree _ _ hx))))
          hΦ hβ hK⟩) hG
  obtain ⟨hQ, hBo, hcov, hn, hbd, hs, hc, hp⟩ :=
    hS.last_model hGCH (hf.runsTasks hb towerStages_mem hlate) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  obtain ⟨β, hβ, -, ho⟩ := hS.cofinal _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hS.oneBoundLocalizationIn ⟨β, hβ, ho⟩ hS.allPic hCH hG (hS.capturesTower hS.outside hG),
    hu.last hS.allPic hGCH (hS.small_conditions hCH) hG⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing.FarQSetRows
