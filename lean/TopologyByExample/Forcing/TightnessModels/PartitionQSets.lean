/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.TightnessModels.IterateLines
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised
import TopologyByExample.Forcing.BoundedQSet.Realised

/-!
# Uniformising towers with an uncountable `Q`-set and a partition into closed sets

The iterations which code the subsets of an uncountable set of reals and preserve a partition of the
reals into `ℵ₁` closed sets leave some stages free. We use there the coding forcings for all towers
which have the same rows as the tower of the ground model at all indices in a closed unbounded set.
These forcings preserve the partition. The last model has an uncountable `Q`-set, a partition of the
reals into `ℵ₁` closed sets and a uniformising tower, and `𝔡 = ℵ₁`. We may choose whether
`non(ℳ) = ℵ₁` and whether there are Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionTight (Index)
open TowerCoding

namespace UniverseProfile

/-- **Uniformising towers with an uncountable `Q`-set and partitions.** The profiles with an
uncountable `Q`-set, `𝔡 = ℵ₁`, `𝔠 = ℵ₂` and a partition of the reals into `ℵ₁` closed sets. The
first argument says whether `non(ℳ) > ℵ₁`, and the second one whether there are no Souslin
trees. -/
theorem exists_qSet_partition_uniformisingTower (n sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false false false n false true sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨b, hb, b', hb', ⟨hbf, hbs⟩, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  have he := L.setting.meme
  have hB := L.setting.memB
  -- The iterands at the stages which are not used for towers.
  obtain ⟨W, hW, hWT, hWL, hWs, hWm⟩ : ∃ W : CSIterSpec M (aleph2In M.carrier), IsBackdrop W ∧
      Supplies W PreservesSouslin ∧
      (Supplies W fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X) ∧
      (n = false → SuppliesSlalom W) ∧ (n = true → Supplies W MakesMeagre) := by
    cases n
    · obtain ⟨a, ha, ha0⟩ := PartitionQSet.exists_constant M
      exact ⟨_, isBackdrop_spec D ha, supplies_task_preservesSouslin D ha,
        PartitionQSet.supplies_codes_preservesLines D ha L.params ha0,
        fun _ ↦ supplies_task_slalom D ha, fun h ↦ (Bool.false_ne_true h).elim⟩
    · exact ⟨_, isBackdrop_wide M, supplies_wide_preservesSouslin M _ _,
        PartitionTight.supplies_wide_preservesLines M aleph2In_mem isOrdinal_aleph2In hX,
        fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ ↦ supplies_wide_makesMeagre M _ _⟩
  let R := withLines he hB hb' W
  have hR : IsBackdrop R := isBackdrop_withLines he hB hb' hW
  have hRs (h : n = false) : SuppliesSlalom R :=
    supplies_withLines he hB hb' (supplies_line_slalom M he hB hb') (hWs h)
  have hRL := supplies_withLines_preservesLines he hB hb'
    (fun W _ θ N h hN ↦ (L.params W θ N h hN).2) L.setting.tower.ne_empty hfree.1 hWL
  obtain ⟨T, hT, hTs, hTL, hTR, htree⟩ : ∃ T, IsBackdrop T ∧ (n = false → SuppliesSlalom T) ∧
      (Supplies T fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X) ∧
      (∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage T R β) ∧
      ∀ G (hG : IsGeneric (csIterPoset M (PartitionQSet.withCodes D hb T)
        (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · exact ⟨R, hR, hRs, hRL, fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩, fun G hG ↦
        iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM
          (PartitionQSet.allPic_withCodes D hb hR) (fun γ hγ K hK ↦
            PartitionQSet.withCodes_stage D hb (supplies_task_preservesSouslin D hb)
              (supplies_withLines he hB hb' (supplies_line_preservesSouslin M he hB hb') hWT)
                hγ hK) hG))⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := hR.withTrees hb hk
      exact ⟨_, hT, fun h ↦ supplies_withTrees hb hk (supplies_tree_slalom M hk hb) (hRs h),
        supplies_withTrees hb hk (PartitionQSet.supplies_tree_preservesLines M hk hb C
          (Index M.carrier) B X) hRL, fun β hβ h ↦ sameStage_withTrees hb hk ⟨hbf, hbs⟩ hβ h,
        fun G hG ↦ iff_of_true rfl
          (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (PartitionQSet.allPic_withCodes D hb hT)
            hCH (PartitionQSet.small_withCodes D hb hT hCH)
            (PartitionQSet.usesTrees_withCodes D hb R hk hf) hbf hbs hG)⟩
  have hS (β) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
      SameStage (PartitionQSet.withCodes D hb T) R β :=
    SameStage.trans (.mix_right _ fun hs ↦
      ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ h).mp hs).1) (hTR β hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting (hM.gch rfl) hbf hbs hG
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hbd := bounding_iteration hAll.proper fun γ hγ K hK H hH ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK H hH
  have hn : n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    cases n
    · have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
        PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb) (hTs rfl) hγ hK H hH) _
          (ZFSet.mem_insert _ _) G hG
      exact iff_of_false Bool.false_ne_true (not_not_intro (hs.meagreUniformityEqAleph1In
        (subset_genericExtension _ hG.one_mem) hCH h1))
    · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (cofinally_of_sameStage_lines he hB hb' hfree hS (hWm rfl)))
  exact ⟨_, holds_of_dominating _ hc hQ hd hn (iff_of_true rfl hP) (htree G hG), hc,
    existsUniformisingTowerIn_of_servesLines he hB hb' hAll.proper (hAll.aleph2CC hCH)
      (PartitionQSet.small_withCodes D hb hT hCH) (servesLines_of_sameStage he hB hb' hfree hS)
      L.setting.code L.setting.tower hG h1 fun _ hf ↦ (hbd _ _ G hG).dominated hf⟩

assert_standard_axioms exists_qSet_partition_uniformisingTower

end UniverseProfile

end TopologyByExample.Forcing
