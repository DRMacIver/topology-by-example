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
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.JointProfiles.QSets
import all TopologyByExample.Forcing.PartitionQSet.Realised

/-!
# Uncountable `Q`-sets and closed partitions without Souslin trees

We iterate the coding forcings for `Q`-sets together with the poset of codes which destroys all
Souslin trees. This poset is totally proper, so it preserves lines and a closed partition of the
ground model. Over the constructible model there is hence a model with an uncountable `Q`-set and a
partition of the Cantor space into `ℵ₁` closed sets, without Souslin trees, which has a countably
compact dense system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet PartitionForcing.Different
open SubOstaszewski UniverseProfile
open PartitionTight (Index)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

/-- The poset of codes preserves lines. -/
theorem supplies_smallTree_preservesLines (M : CTM.{u}) {C Ω B X : ZFSet.{u}} :
    Supplies (smallTreeSpec M) fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C Ω B X :=
  (supplies_smallTree_totallyProper M).mono fun _ _ h ↦
    PartitionTight.preservesLines_of_totallyProper h

/-- **An uncountable `Q`-set with small invariants, with partitions, without Souslin trees, and with
a countably compact dense system.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_partition_noTree_compact : ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧
    (withQSet true false false false false false true true).Holds N.carrier ∧
    ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, hstar, hdia⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hdia, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := hM.ch
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := PartitionQSet.exists_lines hCH
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  have hT : IsBackdrop (smallTreeSpec M) := isBackdrop_smallTree M
  have hTL := supplies_smallTree_preservesLines M (C := C) (Ω := Index M.carrier) (B := B) (X := X)
  have hAll := PartitionQSet.allPic_withCodes D hb hT
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M
    (PartitionQSet.withCodes D hb (smallTreeSpec M)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ :=
    PartitionQSet.withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
  have hP := L.closedPartitionIn hAll.proper (fun _ hγ _ hK ↦
    PartitionQSet.withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have htree : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
      exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_smallTree_destroys hβ
        (fun h ↦ ZFSet.notMem_empty _ ((PartitionQSet.mem_codes hf hβ hβb).mp h).1) hK
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    PartitionQSet.withCodes_stage D hb (supplies_task_slalom D hb) (suppliesSlalom_smallTree M) hγ
      hK H hH) _ (ZFSet.mem_insert _ _) G hG
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier := hs.meagreUniformityEqAleph1In
    (subset_genericExtension _ hG.one_mem) hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
  exact ⟨M.extend _ hG, hc, holds_of_dominating _ hc hQ hd
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (iff_of_true rfl hP)
    (iff_of_true rfl htree),
    existsCompactDenseSystemIn_of_stages_list D hstar L.setting.tower (empty_mem M.carrier)
      hAll.proper (fun γ hγ K hK ↦ PartitionQSet.withCodes_stage D hb
        ((supplies_task_keepsFrom D hb).mono fun _ _ h ↦ h.keepsLists)
        (supplies_smallTree_keepsLists D) hγ hK) hG⟩

end TopologyByExample.Forcing.GradedFull
