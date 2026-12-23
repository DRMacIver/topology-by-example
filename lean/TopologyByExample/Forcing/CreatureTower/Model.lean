/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureTower.Assembly
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# An uncountable `Q`-set and Borel's conjecture with small `cov(ℳ)` and large `𝔰` and `𝔟`

We iterate the prolongation of a tower, posets which split graphs along the sets of the tower, and
Miller forcing, with countable support. In the last model there is an uncountable `Q`-set, Borel's
conjecture holds, `cov(ℳ) = ℵ₁`, and `𝔰`, `𝔟`, `𝔡` and `non(ℳ)` are equal to `𝔠 = 2^ℵ₁ = ℵ₂`. A
Souslin tree of the first model is still a Souslin tree. If in addition the Souslin trees of the
intermediate models are used as iterands, then there are no Souslin trees in the last model.

The existence of the splitting posets over models of GCH is a hypothesis of the theorems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation CreatureQSet

variable {M : CTM.{u}} {b k : ZFSet.{u}}

namespace SplittingAlong

/-- Miller forcing can be used at the odd stages without a task. -/
theorem isPartner_miller : IsPartner (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  localizes := fun _ β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦
    ((supplies_miller_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees and Miller forcing can be used at the odd stages without a task. -/
theorem isPartner_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    IsPartner (withTrees hb hk (millerIterSpec M)) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) isPartner_miller.pic
  localizes 𝓑 := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦ ?_)
      (isPartner_miller.localizes 𝓑)
    exact CreatureModel.localizesIn_of_slalom (V := (M.extend P hK).carrier)
      (subset_genericExtension P hK.one_mem)
      (supplies_tree_slalom M hk hb β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact isPartner_miller.small γ P hcc hs

end SplittingAlong

open SplittingAlong

/-- If the splitting posets exist over models of GCH, then there is a model with an uncountable
`Q`-set and a Souslin tree in which Borel's conjecture holds, `cov(ℳ) = ℵ₁`, and `𝔰`, `𝔟` and
`non(ℳ)` are larger than `ℵ₁`. -/
theorem exists_ctm_tower_souslin (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ D : Params M.carrier, Nonempty (SplittingAlong D)) :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ BorelIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
      ¬SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨D, ⟨F⟩⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_oddBook hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.iter hb (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  exact ⟨M.extend _ hG, ⟨W, subset_genericExtension _ hG.one_mem hW,
    isPartner_miller.preserves_souslin hb
      (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N) hG hW hWT⟩,
    isPartner_miller.last_model hb hGCH hbf hbs hG⟩

/-- If the splitting posets exist over models of GCH, then there is a model with an uncountable
`Q`-set and without Souslin trees in which Borel's conjecture holds, `cov(ℳ) = ℵ₁`, and `𝔰`, `𝔟`
and `non(ℳ)` are larger than `ℵ₁`. -/
theorem exists_ctm_tower_noSouslin (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ D : Params M.carrier, Nonempty (SplittingAlong D)) :
    ∃ N : CTM.{u}, ¬ExistsBinarySouslinTreeIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ BorelIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬MeagreUniformityEqAleph1In N.carrier ∧ ¬BoundingNumberEqAleph1In N.carrier ∧
      ¬SplittingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D, ⟨F⟩⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := exists_oddBook_empty hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hT := isPartner_trees hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.iter hb (withTrees hb hk (millerIterSpec M))) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
  refine ⟨M.extend _ hG, not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
    (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf (fun x hx α hα ↦ ?_) hG,
    hT.last_model hb hGCH hbf hbs hG⟩
  · have he : β ∉ evens (aleph2In M.carrier) := fun he ↦
      ZFSet.notMem_empty _ (hbe β he c hc ▸ h0)
    have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
    have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
    refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingAlong.iter, towerIter, oddSpec, withTrees, mix, ite_eq_right he,
          ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingAlong.iter, towerIter, oddSpec, withTrees, mix, ite_eq_right he,
          ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingAlong.iter, towerIter, oddSpec, withTrees, mix, ite_eq_right he,
          ite_eq_right hs, ite_eq_left ht]
        rfl)
  · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
    exact ⟨β, hβ, hαβ, h⟩

end CreatureTower

namespace UniverseProfile

open CreatureTower CreatureQSet

/-- If the splitting posets exist over models of GCH, then it is consistent that
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)` with `2^ℵ₁ = 𝔠` and Borel's conjecture, and that there are an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_borel_of (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ D : Params M.carrier, Nonempty (SplittingAlong D)) :
    (withQSet false true true false true true false false).Realised.{u} := by
  obtain ⟨M, hT, hQ, hB, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_tower_souslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬DominatingNumberEqAleph1In M.carrier := fun h ↦
    hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
  constructor <;> simp [withQSet, withTree, *]

/-- If the splitting posets exist over models of GCH, then it is consistent that
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟, non(ℳ)` with `2^ℵ₁ = 𝔠` and Borel's conjecture, and that there is an
uncountable `Q`-set and there are no Souslin trees. -/
theorem realised_qSet_borel_noSouslin_of (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ D : Params M.carrier, Nonempty (SplittingAlong D)) :
    (withQSet false true true false true true false true).Realised.{u} := by
  obtain ⟨M, hT, hQ, hB, hcov, hn, hb, hs, hc, hp⟩ := exists_ctm_tower_noSouslin.{u} hF
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬DominatingNumberEqAleph1In M.carrier := fun h ↦
    hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
