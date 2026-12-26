/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.BoundedQSet.Backdrop
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Codes
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Models with the slalom property and an uncountable `Q`-set, without Souslin trees

These are the models of `TopologyByExample.Forcing.BoundedQSet.exists_ctm_qSet_noSouslin` and
`TopologyByExample.Forcing.PartitionQSet.exists_ctm_noSouslin`. All iterands of the two iterations
have the slalom property and the first model satisfies CH, so the slaloms of the first model show
the slalom property in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ProperIteration

namespace BoundedQSet

open PartitionForcing.Different

/-- The trees can be used at the stages without a task. -/
private theorem isBackdrop_slalomTree {M : CTM.{u}} {b k : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) : IsBackdrop (treeSpec M hk hb) where
  pic := supplies_tree_isPicIn M hk hb
  bounding := supplies_tree_givesBounding M hk hb
  small := treeSpec_small M hk hb

/-- A model of the slalom property with an uncountable `Q`-set and without Souslin trees in which
point-countable families of closed sets omit points, with `𝔡 = non(ℳ) = ℵ₁` and
`𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_slalom_qSet_noSouslin :
    ∃ N : CTM.{u}, SlalomPropertyIn N.carrier ∧ ExistsQSetIn N.carrier ∧
      ¬ExistsBinarySouslinTreeIn N.carrier ∧ Avoiding N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hR := isBackdrop_slalomTree hb hk
  have hT := hR.withTrees hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (withTrees hb hk (treeSpec M hk hb))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have hAll := hT.allPic D hb
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_slalom D hb) (supplies_withTrees hb hk
      (supplies_tree_slalom M hk hb) (supplies_tree_slalom M hk hb)) hγ hK H hH) _
        (ZFSet.mem_insert _ _) G hG
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hsub := subset_genericExtension _ hG.one_mem
  exact ⟨M.extend _ hG, hs.slalomPropertyIn hsub hCH h1, hQ,
    hR.no_souslinTree hb hk D hkf hCH hbf hbs hG, ha, hc, hp, hd,
    hs.meagreUniformityEqAleph1In hsub hCH h1⟩

end BoundedQSet

namespace PartitionQSet

open BoundedQSet PartitionTight PartitionForcing.Different
open PartitionForcing hiding stagePoset

/-- A model of the slalom property with an uncountable `Q`-set and without Souslin trees in which
the Cantor space is a union of `ℵ₁` disjoint nonempty closed sets, with `𝔡 = non(ℳ) = ℵ₁` and
`𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_slalom_noSouslin :
    ∃ N : CTM.{u}, SlalomPropertyIn N.carrier ∧ ExistsQSetIn N.carrier ∧
      ¬ExistsBinarySouslinTreeIn N.carrier ∧ ClosedPartitionIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := exists_lines hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := treeSpec M hk hb
  have hR : IsBackdrop R := isBackdrop_slalomTree hb hk
  have hRL := supplies_tree_preservesLines M hk hb C (Index M.carrier) B X
  have hT := hR.withTrees hb hk
  have hTL := supplies_withTrees hb hk
    (supplies_tree_preservesLines M hk hb C (Index M.carrier) B X) hRL
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withCodes D hb (withTrees hb hk R))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ := withCodes_last_model D hb hT L.setting hGCH hbf hbs hG
  have hAll := allPic_withCodes D hb hT
  have hsub := subset_genericExtension _ hG.one_mem
  have hP := L.closedPartitionIn hAll.proper
    (fun _ hγ _ hK ↦ withCodes_preservesLines D hb L.params hf hTL hγ hK) hG
  have hS := not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
    (small_withCodes D hb hT hCH) (usesTrees_withCodes D hb R hk hf) hbf hbs hG
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withCodes_stage D hb (supplies_task_slalom D hb) (supplies_withTrees hb hk
      (supplies_tree_slalom M hk hb) (supplies_tree_slalom M hk hb)) hγ hK H hH)
      _ (ZFSet.mem_insert _ _) G hG
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  exact ⟨M.extend _ hG, hs.slalomPropertyIn hsub hCH h1, hQ, hS, hP, hc, hp, hd,
    hs.meagreUniformityEqAleph1In hsub hCH h1⟩

end PartitionQSet

assert_standard_axioms BoundedQSet.exists_ctm_slalom_qSet_noSouslin
assert_standard_axioms PartitionQSet.exists_ctm_slalom_noSouslin

end TopologyByExample.Forcing
