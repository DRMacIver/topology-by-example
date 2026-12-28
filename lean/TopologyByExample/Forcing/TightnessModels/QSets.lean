/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.Iterate
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.TightnessModels.Iterate

/-!
# Uniformising towers with an uncountable `Q`-set and `𝔡 = ℵ₁`

The iterations which code the subsets of an uncountable set of reals by bounding forcings leave some
stages free. We use the coding forcings for all towers at such stages. The last model has an
uncountable `Q`-set and a uniformising tower, `𝔡 = ℵ₁`, and no partition of the reals into `ℵ₁`
closed sets. We may choose whether `non(ℳ) = ℵ₁` and whether there are Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open PartitionForcing hiding stagePoset
open TowerCoding

namespace UniverseProfile

/-- **Uniformising towers with an uncountable `Q`-set.** The profiles with an uncountable `Q`-set,
`𝔡 = ℵ₁`, `𝔠 = ℵ₂` and without partitions. The first argument says whether `non(ℳ) > ℵ₁`, and the
second one whether there are no Souslin trees. -/
theorem exists_qSet_noPartition_uniformisingTower (n sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, b', hb', ⟨hbf, hbs⟩, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have he := C.meme
  -- The iterands at the stages which are not used for towers.
  obtain ⟨W, hW, hWT, hWs, hWm⟩ : ∃ W : CSIterSpec M (aleph2In M.carrier), IsBackdrop W ∧
      Supplies W PreservesSouslin ∧ (n = false → SuppliesSlalom W) ∧
      (n = true → Supplies W MakesMeagre) := by
    cases n
    · exact ⟨_, isBackdrop_tower M he hb', supplies_tower_preservesSouslin M he hb',
        fun _ ↦ supplies_tower_slalom M he hb', fun h ↦ (Bool.false_ne_true h).elim⟩
    · exact ⟨_, isBackdrop_wide M, supplies_wide_preservesSouslin M _ _,
        fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ ↦ supplies_wide_makesMeagre M _ _⟩
  let R := withTowers he hb' W
  have hR : IsBackdrop R := isBackdrop_withTowers he hb' hW
  have hRs (h : n = false) : SuppliesSlalom R :=
    supplies_withTowers he hb' (supplies_tower_slalom M he hb') (hWs h)
  obtain ⟨T, hT, hTs, hTR, htree⟩ : ∃ T, IsBackdrop T ∧ (n = false → SuppliesSlalom T) ∧
      (∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage T R β) ∧
      ∀ G (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · exact ⟨R, hR, hRs, fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩, fun G hG ↦
        iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
          (hR.allPic D hb) (fun γ hγ K hK ↦ withTasks_stage D hb
            (supplies_task_preservesSouslin D hb) (supplies_withTowers he hb'
              (supplies_tower_preservesSouslin M he hb') hWT) hγ hK) hG))⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      exact ⟨_, hR.withTrees hb hk, fun h ↦ supplies_withTrees hb hk
        (supplies_tree_slalom M hk hb) (hRs h), fun β hβ h ↦
          sameStage_withTrees hb hk ⟨hbf, hbs⟩ hβ h, fun G hG ↦
          iff_of_true rfl (hR.no_souslinTree hb hk D hkf hCH hbf hbs hG)⟩
  have hS (β) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
      SameStage (withTasks D hb T) R β :=
    SameStage.trans (.mix_right _ fun hs ↦ ((mem_tasks hf hβ h).mp hs).1 rfl) (hTR β hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C (hM.gch rfl) hbf hbs hG
  have hAll := hT.allPic D hb
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hbd := bounding_iteration hAll.proper fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK H hH
  have hn : n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    cases n
    · have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
        withTasks_stage D hb (supplies_task_slalom D hb) (hTs rfl) hγ hK H hH) _
          (ZFSet.mem_insert _ _) G hG
      exact iff_of_false Bool.false_ne_true (not_not_intro (hs.meagreUniformityEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH h1))
    · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (cofinally_of_sameStage he hb' hfree hS (hWm rfl)))
  exact ⟨_, holds_of_dominating _ hc hQ hd hn
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha)) (htree G hG), hc,
    existsUniformisingTowerIn_of_servesTowers he hb' hAll.proper (hAll.aleph2CC hCH)
      (hT.small_withTasks D hb hCH) (servesTowers_of_sameStage he hb' hfree hS) C.code C.memB
      C.tower hG h1 fun _ hf ↦ (hbd _ _ G hG).dominated hf⟩

assert_standard_axioms exists_qSet_noPartition_uniformisingTower

end UniverseProfile

end TopologyByExample.Forcing
