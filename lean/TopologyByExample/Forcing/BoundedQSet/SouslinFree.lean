/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.BoundedQSet.Iterate
public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# An uncountable `Q`-set, Souslin's hypothesis and no partition with small `𝔡`

Start with a model of GCH. Iterate `ω₂` times with countable support the forcings which code a set
of countable ordinals, the forcings which add a point outside a given family of closed sets, and the
Souslin trees of the intermediate models. In the result `𝔡 = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂`, there is an
uncountable `Q`-set, there are no Souslin trees, and Cantor space is not a union of `ℵ₁` disjoint
nonempty closed sets. All iterands have the slalom property, so `non(ℳ) = ℵ₁`. If forcings with wide
trees are used at the remaining stages, then `non(ℳ) = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing ProperIteration PartitionForcing.Different

/-- The trees can be used at the stages without a task. -/
theorem isBackdrop_tree {M : CTM.{u}} {b k : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) : IsBackdrop (treeSpec M hk hb) where
  pic := supplies_tree_isPicIn M hk hb
  bounding := supplies_tree_givesBounding M hk hb
  small := treeSpec_small M hk hb

/-- A model with an uncountable `Q`-set and without Souslin trees in which point-countable families
of closed sets omit points, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qSet_noSouslin :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ¬ExistsBinarySouslinTreeIn N.carrier ∧
      Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hR := isBackdrop_tree hb hk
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
  exact ⟨M.extend _ hG, hQ, hR.no_souslinTree hb hk D hkf hCH hbf hbs hG, ha, hc, hp, hd,
    hs.meagreUniformityEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)⟩

/-- A model with an uncountable `Q`-set and without Souslin trees in which point-countable families
of closed sets omit points, with `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qSet_noSouslin_uniformity :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ¬ExistsBinarySouslinTreeIn N.carrier ∧
      Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ ¬MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hR : IsBackdrop R := isBackdrop_wide M
  have hT := hR.withTrees hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (withTrees hb hk R)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have hAll := hT.allPic D hb
  have hf := isFunction_of_isFunc hbf
  refine ⟨M.extend _ hG, hQ, hR.no_souslinTree hb hk D hkf hCH hbf hbs hG, ha, hc, hp, hd,
    hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
  have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
  refine supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withTasks, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)

end BoundedQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, there is an uncountable `Q`-set, there
are no Souslin trees, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_noPartition_noSouslin :
    (withQSet true false false false false false false true).Realised.{u} := by
  obtain ⟨M, hQ, hT, ha, hc, hp, hd, hn⟩ := BoundedQSet.exists_ctm_qSet_noSouslin.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := BoundedQSet.not_closedPartitionIn_of_avoiding ha
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ = 𝔠`, there is an uncountable `Q`-set, there are
no Souslin trees, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_noPartition_noSouslin_uniformity :
    (withQSet true false false false true false false true).Realised.{u} := by
  obtain ⟨M, hQ, hT, ha, hc, hp, hd, hn⟩ := BoundedQSet.exists_ctm_qSet_noSouslin_uniformity.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := BoundedQSet.not_closedPartitionIn_of_avoiding ha
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
