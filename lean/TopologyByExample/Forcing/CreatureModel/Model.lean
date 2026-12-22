/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# An uncountable `Q`-set with small `𝔰`, `𝔟`, `cov(ℳ)` and large `𝔡`, `non(ℳ)`

We iterate splitting posets and Miller forcing with countable support. In the last model there is an
uncountable `Q`-set, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. A Souslin tree of the
first model is still a Souslin tree. If in addition the Souslin trees of the intermediate models are
used as iterands, then there are no Souslin trees in the last model.

The existence of the splitting posets over models of GCH is a hypothesis of the theorems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation CreatureQSet

variable {M : CTM.{u}} (F : SplittingPoset M) {b k : ZFSet.{u}}

/-- The slalom property gives localization for all classes. -/
theorem localizesIn_of_slalom {M V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
    (hMV : M ⊆ V) (h : Slalom V W) (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) :
    LocalizesIn 𝒲 𝓑 V W := by
  intro c γ hc hg h1 _ X hX _ _ _ _ f hf hfun _
  exact h c γ ⟨hMV hc.mem, hc.func, hc.val⟩ hg h1 X (hMV hX) f hf hfun

/-- Miller forcing can be used together with splitting posets. -/
theorem isPartner_miller : F.IsPartner (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  localizes := by
    intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
    exact ((supplies_miller_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  rows := fun _ _ _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸
    RowHitting.RowPreservingFor.on (RowHitting.rowPreserving_miller _)
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees and Miller forcing can be used together with splitting posets. -/
theorem isPartner_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    F.IsPartner (withTrees hb hk (millerIterSpec M)) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) (isPartner_miller F).pic
  localizes := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦ ?_)
      (isPartner_miller F).localizes
    exact localizesIn_of_slalom (V := (M.extend P hK).carrier)
      (subset_genericExtension P hK.one_mem)
      (supplies_tree_slalom M hk hb β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  rows := fun p hpM hp ↦ by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ ?_)
      ((isPartner_miller F).rows p hpM hp)
    exact rowPreservingOn_intervals (supplies_tree_isPicIn M hk hb β hβ P ho Q h₁ h₂ h₃ K hK).proper
      (supplies_tree_givesBounding M hk hb β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact (isPartner_miller F).small γ P hcc hs

/-- If splitting posets exist over models of GCH, then there is a model with an uncountable `Q`-set
and a Souslin tree in which `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_splitting_souslin
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (SplittingPoset M)) :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  have hT := isPartner_miller F
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
    F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
  refine ⟨M.extend _ hG, ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩,
    hAll.not_dominating hCH hG fun α hα ↦ ?_, hT.last_model hb hGCH hbf hbs hG⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_miller_addsUnbounded hβ
    (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK⟩

/-- If splitting posets exist over models of GCH, then there is a model with an uncountable `Q`-set
and without Souslin trees in which `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡 = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_splitting_noSouslin
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (SplittingPoset M)) :
    ∃ N : CTM.{u}, ¬ExistsBinarySouslinTreeIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hT := isPartner_trees F hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb (withTrees hb hk (millerIterSpec M)))
      (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  refine ⟨M.extend _ hG, not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
    (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG,
    hAll.not_dominating hCH hG fun α hα ↦ ?_, hT.last_model hb hGCH hbf hbs hG⟩
  · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
    have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
    refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
  · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
    have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
    refine supplies_miller_addsUnbounded β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)

end CreatureModel

namespace UniverseProfile

open CreatureModel

/-- If splitting posets exist over models of GCH, then it is consistent that
`𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there are an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qSet_splitting_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (SplittingPoset M)) :
    (withQSet true false true false true false false false).Realised.{u} := by
  obtain ⟨M, hT, hd, hQ, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_splitting_souslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

/-- If splitting posets exist over models of GCH, then it is consistent that
`𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` with `2^ℵ₁ = 𝔠`, and that there is an uncountable `Q`-set and
there are no Souslin trees. -/
theorem realised_qSet_splitting_noSouslin_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (SplittingPoset M)) :
    (withQSet true false true false true false false true).Realised.{u} := by
  obtain ⟨M, hT, hd, hQ, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_splitting_noSouslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
