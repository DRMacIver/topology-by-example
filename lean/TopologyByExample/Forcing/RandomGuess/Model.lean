/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.RandomGuess.LastModel
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# An uncountable `Q`-set with small `non(ℳ)` and large `𝔡`

We iterate coding posets and Miller forcing with countable support. In the last model there is an
uncountable `Q`-set, `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁` and `𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`. A Souslin tree of the
first model is still a Souslin tree. If in addition the Souslin trees of the intermediate models are
used as iterands, then there are no Souslin trees in the last model.

The one-step property of the coding posets is a hypothesis of the theorems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open IsGround

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-- If the coding posets have the one-step property, then a model of the continuum hypothesis has
stages with all the properties needed for the iteration. -/
theorem nonempty_codingGround (hCH : CHIn M.carrier)
    (hstep : ∀ {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} (h : IsGround M.carrier ι r U),
      ∃ p₀ ∈ M.carrier, CodeStep h p₀) : Nonempty (CodingGround M) := by
  obtain ⟨ι, r, U, h⟩ := exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_systems M.carrier U
  obtain ⟨p₀, hp, hs⟩ := hstep h
  exact ⟨⟨ι, r, U, O, J, p₀, h, hO, hJ, hp, hm, hs⟩⟩

variable (D : CodingGround M)

/-- Miller forcing can be used together with coding posets. -/
theorem companion_miller : D.Companion (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  steps := supplies_miller.mono fun N _ h ↦ h ▸ steps_miller D.ground D.merges N
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees and Miller forcing can be used together with coding posets. -/
theorem companion_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    D.Companion (withTrees hb hk (millerIterSpec M)) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) (companion_miller D).pic
  steps := supplies_withTrees hb hk (supplies_tree_steps D.ground hk hb) (companion_miller D).steps
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact (companion_miller D).small γ P hcc hs

/-- If the coding posets have the one-step property over models of GCH, then there is a model with
an uncountable `Q`-set and a Souslin tree in which `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁` and
`𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_coding_souslin
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (CodingGround M)) :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  have hT := companion_miller D
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic D.ground hb
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦ by
    have hc := CodingGround.catching hb hT (ZFSet.mem_insert_of_mem _ hγ) hK
    have hp : PreservesSouslin _ ((csIterStageQ M (D.spec hb (millerIterSpec M)) hγ).eval hK) := by
      by_cases hs : γ ∈ tasks M b
      · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (supplies_code D.ground hb) hγ hs hK
        exact (congrArg (PreservesSouslin _) he).mpr (preservesSouslin_codePoset D.ground hN hY hc)
      · exact (congrArg (PreservesSouslin _) (mix_of_notMem _ supplies_miller hγ hs hK)).mpr
          (CreatureModel.preservesSouslin_miller _)
    exact hp H hH W (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _
      (ZFSet.mem_insert _ _) G hG
  have hd : ¬DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine hAll.not_dominating hCH hG fun α hα ↦ ?_
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ PartitionForcing.small_empty α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ supplies_miller_addsUnbounded hβ
      (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK⟩
  exact ⟨M.extend _ hG, ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩, hd,
    CodingGround.last_model hb hT hGCH hbf hbs hG
      fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)⟩

/-- If the coding posets have the one-step property over models of GCH, then there is a model with
an uncountable `Q`-set and without Souslin trees in which `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁` and
`𝔡 = 𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_coding_noSouslin
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (CodingGround M)) :
    ∃ N : CTM.{u}, ¬ExistsBinarySouslinTreeIn N.carrier ∧ ¬DominatingNumberEqAleph1In N.carrier ∧
      ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hT := companion_trees D hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (D.spec hb (withTrees hb hk (millerIterSpec M)))
      (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic D.ground hb
  have hd : ¬DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine hAll.not_dominating hCH hG fun α hα ↦ ?_
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ PartitionForcing.small_empty α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
    have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
    refine supplies_miller_addsUnbounded β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
  refine ⟨M.extend _ hG, not_existsBinarySouslinTreeIn_of_trees hb hk hkf hAll hCH
    (hT.small_conditions D.ground hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG,
    hd, CodingGround.last_model hb hT hGCH hbf hbs hG
      fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)⟩
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withCodes, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
      rfl)

end RandomGuess

namespace UniverseProfile

open RandomGuess

/-- If the coding posets have the one-step property over models of GCH, then it is consistent that
`𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` with `2^ℵ₁ = 𝔠`, and that there are an uncountable `Q`-set and a
Souslin tree. -/
theorem realised_qSet_coding_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (CodingGround M)) :
    (withQSet true false true false false false false false).Realised.{u} := by
  obtain ⟨M, hT, hd, hQ, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_coding_souslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

/-- If the coding posets have the one-step property over models of GCH, then it is consistent that
`𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` with `2^ℵ₁ = 𝔠`, and that there is an uncountable `Q`-set and
there are no Souslin trees. -/
theorem realised_qSet_coding_noSouslin_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier → Nonempty (CodingGround M)) :
    (withQSet true false true false false false false true).Realised.{u} := by
  obtain ⟨M, hT, hd, hQ, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_coding_noSouslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
