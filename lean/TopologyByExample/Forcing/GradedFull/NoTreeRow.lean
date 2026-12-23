/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.ListStages
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.JointProfiles.QSets

/-!
# Uncountable `Q`-sets and countably compact dense systems without Souslin trees

We iterate the coding forcings for `Q`-sets together with the poset of codes which destroys all
Souslin trees. Over the constructible model a system of neighbourhoods of the ground model stays
full. So there is a model with an uncountable `Q`-set and without Souslin trees which has a
countably compact dense system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open SubOstaszewski UniverseProfile
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

/-- **An uncountable `Q`-set with small invariants, without partitions and Souslin trees, and with a
countably compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_noPartition_noTree_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false false false false true).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hT : IsBackdrop (smallTreeSpec M) := isBackdrop_smallTree M
  have hAll := hT.allPic D hb
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (smallTreeSpec M)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have htree : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_smallTree_destroys hβ
        (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_slalom D hb) (suppliesSlalom_smallTree M) hγ hK H hH) _
    (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding ha))
    (iff_of_true rfl htree),
    existsCompactDenseSystemIn_of_stages_list D hstar C.tower (empty_mem M.carrier) hAll.proper
      (fun γ hγ K hK ↦ withTasks_stage D hb
        ((supplies_task_keepsFrom D hb).mono fun _ _ h ↦ h.keepsLists)
        (supplies_smallTree_keepsLists D) hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
