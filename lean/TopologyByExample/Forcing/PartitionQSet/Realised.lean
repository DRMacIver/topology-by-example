/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.PartitionQSet.Codes
import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel

/-!
# An uncountable `Q`-set and a partition with `𝔡 = non(ℳ) = ℵ₁`

Start with a model of GCH and iterate `ω₂` times with countable support the forcings which code a
set of countable ordinals. All iterands have the one-step preservation property for lines, so a
partition of the Cantor space into `ℵ₁` closed sets of the first model is a partition in the last
model. In this model `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂` and there is an uncountable `Q`-set. A
Souslin tree of the first model is preserved. If we also force with the Souslin trees of the
intermediate models, then there are no Souslin trees in the last model.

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

/-- There is a bookkeeping function which gives the set `{∅}` at each stage. -/
private theorem exists_constant (M : CTM.{u}) :
    ∃ b ∈ M.carrier, ∀ β ∈ aleph2In M.carrier, ∅ ∈ entry b β := by
  have h0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
  refine ⟨ZFSet.prod (aleph2In M.carrier) {{∅}}, prod_mem aleph2In_mem (singleton_mem h0),
    fun β hβ ↦ ?_⟩
  have hf : IsFunction (ZFSet.prod (aleph2In M.carrier) {({∅} : ZFSet.{u})}) :=
    ⟨fun z hz ↦ by
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨a, b, rfl⟩, fun a x y hx hy ↦ by
      rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hx).2,
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2]⟩
  rw [entry_eq hf (ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.mem_singleton.mpr rfl⟩)]
  exact ZFSet.mem_singleton.mpr rfl

/-- The coding forcings can also be used at the other stages. -/
private theorem isBackdrop_spec {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}}
    (hb : b ∈ M.carrier) : IsBackdrop (spec M D hb) where
  pic := supplies_task_isPicIn D hb
  bounding := supplies_task_givesBounding D hb
  small := fun _ _ ↦ mixData_small M D

/-- The trees can be used at the stages without a code. -/
private theorem isBackdrop_tree {M : CTM.{u}} {b k : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) : IsBackdrop (treeSpec M hk hb) where
  pic := supplies_tree_isPicIn M hk hb
  bounding := supplies_tree_givesBounding M hk hb
  small := treeSpec_small M hk hb

/-- A model with an uncountable `Q`-set and a Souslin tree in which the Cantor space is a union of
`ℵ₁` disjoint nonempty closed sets, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_souslinTree :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ClosedPartitionIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := exists_lines hCH
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  obtain ⟨b', hb', hb0⟩ := exists_constant M
  let R := spec M D hb'
  have hR : IsBackdrop R := isBackdrop_spec D hb'
  have hRL := supplies_codes_preservesLines D hb' (C := C) (Ω := Index M.carrier) L.params hb0
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withCodes D hb R)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, hc, hp, hd⟩ := withCodes_last_model D hb hR L.setting hGCH hbf hbs hG
  have hAll := allPic_withCodes D hb hR
  have hsub := subset_genericExtension _ hG.one_mem
  have hP := L.closedPartitionIn hAll.proper
    (fun _ hγ _ hK ↦ withCodes_preservesLines D hb L.params hf hRL hγ hK) hG
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
    withCodes_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_task_preservesSouslin D hb') hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _)
        G hG
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withCodes_stage D hb (supplies_task_slalom D hb) (supplies_task_slalom D hb') hγ hK H hH)
      _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, hQ, ⟨W, hsub hW, hS⟩, hP, hc, hp, hd, hs.meagreUniformityEqAleph1In hsub hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)⟩

/-- A model with an uncountable `Q`-set and without Souslin trees in which the Cantor space is a
union of `ℵ₁` disjoint nonempty closed sets, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_noSouslin :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ¬ExistsBinarySouslinTreeIn N.carrier ∧
      ClosedPartitionIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hf := isFunction_of_isFunc hbf
  obtain ⟨C, B, A, e, X, L⟩ := exists_lines hCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  let D : Ground M.carrier := ⟨B, A, e, L.setting.memB, L.setting.memA, L.setting.meme⟩
  let R := treeSpec M hk hb
  have hR : IsBackdrop R := isBackdrop_tree hb hk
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
  exact ⟨M.extend _ hG, hQ, hS, hP, hc, hp, hd, hs.meagreUniformityEqAleph1In hsub hCH
    (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)⟩

end PartitionQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, there are an uncountable `Q`-set and a
Souslin tree, and Cantor space is a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_partition :
    (withQSet true false false false false false true false).Realised.{u} := by
  obtain ⟨M, hQ, hT, hP, hc, hp, hd, hn⟩ := PartitionQSet.exists_ctm_souslinTree.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, there is an uncountable `Q`-set, there
are no Souslin trees, and Cantor space is a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_partition_noSouslin :
    (withQSet true false false false false false true true).Realised.{u} := by
  obtain ⟨M, hQ, hT, hP, hc, hp, hd, hn⟩ := PartitionQSet.exists_ctm_noSouslin.{u}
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
