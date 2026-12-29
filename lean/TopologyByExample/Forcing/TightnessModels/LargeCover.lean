/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.LargeCover
public import TopologyByExample.Forcing.TightnessModels.IterateLines
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.ProperModels.Cohen

/-!
# A uniformising tower and an uncountable Q-set with large covering number

Start with a rapid tower and separate the differences of towers agreeing with it on a club.
It suffices to do this for towers with arbitrarily late gaps, so the original tower is still
eligible if the ground model functions stay unbounded. The one separation principle yields
both a uniformising tower and a Q-set. Cohen reals raise the covering number, while additional
stages determine the splitting number and the existence of Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation BoundedQSet TowerCoding
open PartitionForcing hiding stagePoset
open PartitionForcing.Different

variable {M : CTM.{u}}

/-- The task stages are cofinal for any complete bookkeeping function. -/
theorem IsBookkeeping.cofinally_tasks {A T : CSIterSpec M (aleph2In M.carrier)} {b : ZFSet.{u}}
    (hB : IsBookkeeping M b) (hb : b ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) :
    Cofinally (mix A T (tasks_mem hb)) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 {∅} (small_insert small_empty small_empty) α hα
  have hs : β ∈ tasks M b := (mem_tasks (isFunction_of_isFunc hB.1) hβ hβb).mpr
    ⟨tag_ne_empty, fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)⟩
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem _ hA hβ hs hK⟩

/-- **Large covering and small bounding with an uncountable Q-set and a uniformising tower.**
Choose both the splitting number and the existence of a Souslin tree. -/
theorem UniverseProfile.exists_qSet_largeCover_uniformisingTower (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨b, hb, b', hb', hB, hf⟩ := exists_servesFreeStages (hM.gch rfl)
  obtain ⟨B, A, e, E⟩ := exists_setting hM.ch
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let W := withLines E.meme E.memB hb' (largeCoverSpec M s true) .unbounded
  obtain ⟨hC, hc, hCS, -⟩ := largeCoverSpec_supplies M s false
  obtain ⟨hR, hr, hRS, -, hR'⟩ := largeCoverSpec_supplies M s true
  have hL := isBackdrop_line M E.meme E.memB hb' .unbounded
  let P (T : CSIterSpec M (aleph2In M.carrier)) :=
    Supplies T (KeepsRows s) ∧ Iterand.HasSmallNames T
  have hW : P W := ⟨supplies_withLines E.meme E.memB hb' hL.keepsRows hR, .mix _ hL.small hr⟩
  have hAll (T) (hT : P T) : AllPic (mix C T (tasks_mem hb)) :=
    ((supplies_mix _ hC hT.1).mono fun _ _ h ↦ h.pic).stage
  have hSm (T) (hT : P T) :
      (csIterPoset M (mix C T (tasks_mem hb)) (ZFSet.mem_insert _ _)).P ⊆
        PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ ((hAll T hT).aleph2CC hM.ch) (.mix _ hc hT.2) _ _
  have hWS : Supplies W PreservesSouslin := supplies_withLines E.meme E.memB hb'
    (supplies_line_preservesSouslin M E.meme E.memB hb' .unbounded) hRS
  obtain ⟨T, hT, huse, -, G, hG, htree⟩ := exists_filler (P := P) (A := C) hM hb hB hW
    (fun _ hk ↦ ⟨supplies_withTrees hb hk (isBackdrop_tree hb hk).keepsRows hW.1,
      .mix _ (isBackdrop_tree hb hk).small hW.2⟩) hAll hSm
    (supplies_mix _ hCS hWS).stage sh
  have hkeep : Supplies (mix C T (tasks_mem hb)) (KeepsRows s) := supplies_mix _ hC hT.1
  have ha := hAll T hT
  obtain ⟨hQ, hU⟩ := qSet_uniformisingTower_of_servesLines hb' E ha.proper
    (ha.aleph2CC hM.ch) (hSm T hT)
    (servesLines_of_sameStage E.meme E.memB hb' hf huse) hG
    (csIter_unbounded ha.proper isLimitOrdinal_aleph2In.2.2
      (hkeep.mono fun _ _ h ↦ h.columns).stage (ZFSet.mem_insert _ _) hG)
  obtain ⟨hbnd, hsplit⟩ := bounds_of_keepsRows hM.ch hkeep hG
  obtain ⟨hv, h2⟩ := holds_qSet_largeCover_of_stages (n := true) ha hM.ch hG hQ htree
    hbnd hsplit (fun h ↦ nomatch h) (hB.cofinally_tasks hb (supplies_cohen_addsCohen M _ _))
    (cofinally_of_sameStage_lines E.meme E.memB hb' hf huse hR') (fun h ↦ nomatch h)
  exact ⟨M.extend _ hG, hv, h2, hU⟩

end TopologyByExample.Forcing
