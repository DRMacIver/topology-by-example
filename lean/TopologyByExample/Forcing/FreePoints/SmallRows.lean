/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreePoints.Partners
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.FreePoints.Iterand
import all TopologyByExample.Forcing.BoundedQSet.SouslinFree
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised

/-!
# Uncountable `Q`-sets and free sets of points with small dominating number

The iterations which code the subsets of an uncountable set of reals by bounding posets give models
with an uncountable `Q`-set and `𝔡 = ℵ₁`. At the stages without a task we use a freeing iterand,
alone or alternating with the poset of wide trees, which makes `non(ℳ)` large. The profiles do not
change, and every point family has an uncountable free set of points.

The proofs of the profiles repeat those in `Forcing/JointProfiles/QSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset
open PartitionTight (Index)

variable {M : CTM.{u}}

/-- The uniformity of the meagre ideal after an iteration in which all iterands have the slalom
property, or in which the reals of earlier models become meagre at arbitrarily late stages. -/
private theorem uniformity_iff {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hCH : CHIn M.carrier) (n : Bool)
    (h : if n then Cofinally S MakesMeagre else
      ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Slalom (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  cases n
  · have hs := slalom_iteration_of_proper hAll.proper h _ (ZFSet.mem_insert _ _) G hG
    exact iff_of_false Bool.false_ne_true (not_not_intro (hs.meagreUniformityEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)))
  · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG h)

/-- **An uncountable `Q`-set and free sets of points with `𝔡 = ℵ₁` and without partitions.** Some
model without Souslin trees has this profile, and in this model every point family has an
uncountable free set of points. The argument says whether `non(ℳ) > ℵ₁`. -/
theorem exists_qSet_noPartition_pointFamiliesFreeIn (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else J
  have hR : IsBackdrop R := by
    cases n
    exacts [hJ.isBackdrop, isBackdrop_wide M]
  have hA := isBackdrop_alternate hJ.isBackdrop hR
  have hT := hA.withTrees hb hk
  have hAll := hT.allPic D hb
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withTasks (D := D) (A := withTrees hb hk (alternate J R)) hb hB hβ h).trans
      (sameStage_withTrees hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withTasks D hb _)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C (hM.gch rfl) hB.1 hB.2 hG
  have hn := uniformity_iff hAll hCH n (by
    cases n
    · exact fun γ hγ K hK H hH ↦ withTasks_stage D hb (supplies_task_slalom D hb)
        (supplies_withTrees hb hk (supplies_tree_slalom M hk hb)
          (CreatureTower.supplies_mix _ hJ.suppliesSlalom hJ.suppliesSlalom)) hγ hK H hH
    · exact (hfree.cofinally hcof).2 _ (supplies_wide_makesMeagre M _ _)) hG
  exact ⟨_, holds_of_dominating _ hc hQ hd hn
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_true rfl (hA.no_souslinTree hb hk D hkf hCH hB.1 hB.2 hG)), hc,
    hJ.pointFamiliesFreeIn hAll hCH (hT.small_withTasks D hb hCH) hfree
      hcof hG⟩

/-- **An uncountable `Q`-set and free sets of points with `𝔡 = ℵ₁` and with partitions.** Some model
without Souslin trees has this profile, and in this model every point family has an uncountable free
set of points. The argument says whether `non(ℳ) > ℵ₁`. -/
theorem exists_qSet_partition_pointFamiliesFreeIn (n : Bool) :
    ∃ N : CTM.{u}, (withQSet true false false false n false true true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hf := isFunction_of_isFunc hB.1
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (nodeCode_mem M)
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := if n then wideSpec M aleph2In_mem isOrdinal_aleph2In else J
  have hR : IsBackdrop R := by
    cases n
    exacts [hJ.isBackdrop, isBackdrop_wide M]
  have hRL : Supplies R fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X := by
    cases n
    exacts [hJ.preservesLines _ _ _ _, PartitionTight.supplies_wide_preservesLines M (C := C)
      (Ω := Index M.carrier) (B := B) aleph2In_mem isOrdinal_aleph2In hX]
  have hT := (isBackdrop_alternate hJ.isBackdrop hR).withTrees hb hk
  have hTL := supplies_withTrees hb hk
    (PartitionQSet.supplies_tree_preservesLines M hk hb C (Index M.carrier) B X)
    (CreatureTower.supplies_mix (evens_mem aleph2In_mem) (hJ.preservesLines _ _ _ _) hRL)
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withCodes (D := D) (A := withTrees hb hk (alternate J R)) hb hB hβ h).trans
      (sameStage_withTrees hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (PartitionQSet.withCodes D hb _)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting (hM.gch rfl) hB.1 hB.2 hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have hn := uniformity_iff hAll hCH n (by
    cases n
    · exact fun γ hγ K hK H hH ↦ PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb)
        (supplies_withTrees hb hk (supplies_tree_slalom M hk hb)
          (CreatureTower.supplies_mix _ hJ.suppliesSlalom hJ.suppliesSlalom)) hγ hK H hH
    · exact (hfree.cofinally hcof).2 _ (supplies_wide_makesMeagre M _ _)) hG
  exact ⟨_, holds_of_dominating _ hc hQ hd hn (iff_of_true rfl hP)
    (iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
      (PartitionQSet.small_withCodes D hb hT hCH)
      (PartitionQSet.usesTrees_withCodes D hb _ hk hf) hB.1 hB.2 hG)), hc,
    hJ.pointFamiliesFreeIn hAll hCH (PartitionQSet.small_withCodes D hb hT hCH) hfree
      hcof hG⟩

assert_standard_axioms exists_qSet_noPartition_pointFamiliesFreeIn
assert_standard_axioms exists_qSet_partition_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
