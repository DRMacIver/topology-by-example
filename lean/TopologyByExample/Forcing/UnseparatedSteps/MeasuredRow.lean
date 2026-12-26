/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.MeasuredModel.Rows
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.UnseparatedSteps.Fillers
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.FreePoints.MeasuredRow
import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.LaverAlternation.Iteration
import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.MeasuredModel.Final
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Free sequences with an uncountable `Q`-set, Borel's conjecture and `𝔰 = ℵ₁ < 𝔟`

We iterate the splitting posets with measured creatures, Laver forcing, the posets which add free
sequences and the small poset which destroys Souslin trees. The last two kinds of posets are totally
proper, so they keep `𝔰 = ℵ₁` and Borel's conjecture.

* `exists_qSet_measured_free`: a model with an uncountable `Q`-set and without Souslin trees, in
  which Borel's conjecture holds, `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, `𝔠 = 2^ℵ₁ = ℵ₂`, and every splitting
  relation of being far has a free sequence of length `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation LaverAlternation
open FarRelationRows hiding withTree
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}}

/-- Mixtures can be used together with splitting posets. -/
private theorem isLocalizing_mix {F : SplittingPoset M} {A A' : CSIterSpec M (aleph2In M.carrier)}
    {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : F.IsLocalizing A) (h' : F.IsLocalizing A') :
    F.IsLocalizing (mix A A' hs) where
  pic := supplies_mix hs h.pic h'.pic
  localizes := supplies_mix hs h.localizes h'.localizes
  small := mix_small hs h.small h'.small

/-- **Free sequences with an uncountable `Q`-set, Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`.**
The model has no Souslin trees. -/
theorem exists_qSet_measured_free :
    ∃ N : CTM.{u}, (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨B⟩, hb, hB⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hBk := hB.isBookkeeping
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hCH
  let T := guessStages B (twoIterands hb (laverIterSpec M) (smallTreeSpec M))
  have hT : F.IsLocalizing T := isLocalizing_mix _ (isFiller_inf.isPartner F).toIsLocalizing
    (isLocalizing_mix _ ((isFiller_free B).isPartner F).toIsLocalizing
      (isLocalizing_mix (emptyStages_mem hb) (isLocalizing_laver F)
        (isFiller_smallTree.isPartner F).toIsLocalizing))
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (laverIterSpec M) Φ ∨ Supplies (smallTreeSpec M) Φ) :
      Cofinally (F.withSplitting hb T) Φ := hB.cofinally hb B (tasks_mem hb) hB.notMem_tasks h
  have hL := hcof (.inl supplies_laver)
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH (fun _ h ↦ hcof (.inr h)) hG
  have hI : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier,
      IsIterand F N hN Q ∨ RowHitting.TotallyProper N.carrier Q :=
    supplies_guessStages B (fun _ _ _ h _ ↦ .inr h) (supplies_mix (emptyStages_mem hb)
      (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h))
      ((supplies_smallTree_totallyProper M).mono fun _ _ h _ ↦ .inr h))
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel_of_totallyProper splittingKeeps hCH hD hF
    hAll (fun γ P hcc hs ↦ by
      by_cases h : γ ∈ tasks M b
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_left h]
        exact F.E.names_small hcc hs F.small F.size
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_right h]
        exact hT.small γ P hcc hs)
    (fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
      fun N hN _ _ hd hg _ ↦ .inl (.split hd hg rfl)) hI hγ hK _)
    (fun α hα ↦ (hL α hα).imp fun _ ⟨hβ, hαβ, h⟩ ↦ ⟨hβ, hαβ, h hβ⟩) hG
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hBk.1 hBk.2 hG fun h ↦
    hn (exists_notMeagre h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    (usesFree_mix B (tasks_mem hb) hB.tasks_free).splittingFarHasFreeSequenceIn hAll hGCH
      (hT.small_conditions hb hCH) hG⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing.FarQSetRows
