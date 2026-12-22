/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.PartitionQSet.Codes
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel

/-!
# An uncountable `Q`-set and a partition with `𝔡 = ℵ₁ < non(ℳ)`

In the iteration of the forcings which code sets of countable ordinals we use the forcing with wide
trees at the remaining stages, which makes the reals of the preceding model meagre. We assume that
this forcing also has the one-step preservation property for lines. Then in the last model
`𝔡 = ℵ₁ < non(ℳ) = 𝔠 = 2^ℵ₁`, there is an uncountable `Q`-set, and the Cantor space is a union of
`ℵ₁` disjoint nonempty closed sets. We obtain such models with and without a Souslin tree. The
assumption is an explicit hypothesis of all theorems in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace PartitionQSet

open TransitiveModel BoundedQSet PartitionTight ProperIteration
open PartitionForcing hiding stagePoset
open PartitionForcing.Different

/-- The forcing with wide trees has the one-step preservation property for lines at all stages of
iterations of length `ω₂`. -/
@[expose] def WidePreservesLines : Prop :=
  ∀ (M : CTM.{u}) (C Ω B X : ZFSet.{u}), Supplies (wideSpec M aleph2In_mem isOrdinal_aleph2In)
    fun N Q ↦ PreservesLines N.carrier Q C Ω B X

/-- A model with an uncountable `Q`-set and a Souslin tree in which the Cantor space is a union of
`ℵ₁` disjoint nonempty closed sets, with `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`, if wide
trees preserve lines. -/
theorem exists_ctm_souslinTree_uniformity (hw : WidePreservesLines.{u}) :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ClosedPartitionIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := exists_lines hCH
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hR : IsBackdrop R := isBackdrop_wide M
  have hRL := hw M C (Index M.carrier) B X
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withCodes D hb R)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ := withCodes_last_model D hb hR L.setting hGCH hbf hbs hG
  have hAll := allPic_withCodes D hb hR
  have hsub := subset_genericExtension _ hG.one_mem
  have hP := L.closedPartitionIn hAll.proper
    (fun _ hγ _ hK ↦ withCodes_preservesLines D hb L.params hf hRL hγ hK) hG
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
    withCodes_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_wide_preservesSouslin M _ _) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _)
        G hG
  refine ⟨M.extend _ hG, hQ, ⟨W, hsub hW, hS⟩, hP, hc, hp, hd,
    hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hs : β ∉ codes M b := fun h ↦ ZFSet.notMem_empty _ ((mem_codes hf hβ hβb).mp h).1
  exact mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ hs hK

/-- A model with an uncountable `Q`-set and without Souslin trees in which the Cantor space is a
union of `ℵ₁` disjoint nonempty closed sets, with `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`, if wide
trees preserve lines. -/
theorem exists_ctm_noSouslin_uniformity (hw : WidePreservesLines.{u}) :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ¬ExistsBinarySouslinTreeIn N.carrier ∧
      ClosedPartitionIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := exists_lines hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hR : IsBackdrop R := isBackdrop_wide M
  have hRL := hw M C (Index M.carrier) B X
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
  refine ⟨M.extend _ hG, hQ, hS, hP, hc, hp, hd,
    hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  have hs : β ∉ codes M b := fun h ↦ ZFSet.notMem_empty _ ((mem_codes hf hβ hβb).mp h).1
  have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
  refine supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)

end PartitionQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ = 𝔠`, there are an uncountable `Q`-set and a
Souslin tree, and Cantor space is a union of `ℵ₁` disjoint nonempty closed sets,
if wide trees preserve lines. -/
theorem realised_qSet_partition_uniformity_of_wide
    (hw : PartitionQSet.WidePreservesLines.{u}) :
    (withQSet true false false false true false true false).Realised.{u} := by
  obtain ⟨M, hQ, hT, hP, hc, hp, hd, hn⟩ := PartitionQSet.exists_ctm_souslinTree_uniformity.{u} hw
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ = 𝔠`, there is an uncountable `Q`-set, there are
no Souslin trees, and Cantor space is a union of `ℵ₁` disjoint nonempty closed sets,
if wide trees preserve lines. -/
theorem realised_qSet_partition_noSouslin_uniformity_of_wide
    (hw : PartitionQSet.WidePreservesLines.{u}) :
    (withQSet true false false false true false true true).Realised.{u} := by
  obtain ⟨M, hQ, hT, hP, hc, hp, hd, hn⟩ := PartitionQSet.exists_ctm_noSouslin_uniformity.{u} hw
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
