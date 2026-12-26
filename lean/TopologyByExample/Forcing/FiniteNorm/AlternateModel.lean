/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`

We iterate splitting posets and posets which add unsplit reals with countable support. In the last
model there is an uncountable `Q`-set, `𝔟 = cov(ℳ) = ℵ₁` and `𝔰 = 𝔠 = 2^ℵ₁ = ℵ₂`. A Souslin tree of
the first model is still a Souslin tree. If in addition the Souslin trees of the intermediate
models are used as iterands, then there are no Souslin trees in the last model.

The existence of the posets over models of GCH is a hypothesis of the theorems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureModel
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {F : SplittingPoset M} {b k : ZFSet.{u}}

/-- Iterands which add unsplit reals can be used together with splitting posets. -/
private theorem isCompanion_unsplit (U : UnsplitIteration M F.𝒲 F.𝓑) : IsCompanion F U.T where
  pic := U.supplies.mono fun _ _ h ↦ h.isPicIn
  localizes := U.supplies.mono fun _ _ h ↦ h.localizes
  almostBounding := U.supplies.mono fun _ _ h ↦ h.almostBounding
  small := U.small

/-- Souslin trees can be used together with a companion of the splitting posets. -/
theorem _root_.TopologyByExample.Forcing.isCompanion_withTrees (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) {A : CSIterSpec M (aleph2In M.carrier)} (hA : IsCompanion F A) :
    IsCompanion F (withTrees hb hk A) where
  toIsLocalizing := isLocalizing_withTrees hb hk hA.toIsLocalizing
  almostBounding := supplies_withTrees hb hk
    ((supplies_tree_givesBounding M hk hb).mono fun _ _ ↦ .of_givesBounding) hA.almostBounding

/-- Souslin trees and iterands which add unsplit reals can be used together with splitting
posets. -/
private theorem isCompanion_trees (U : UnsplitIteration M F.𝒲 F.𝓑) (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) : IsCompanion F (withTrees hb hk U.T) :=
  isCompanion_withTrees hb hk (isCompanion_unsplit U)

/-- The statements about both models apart from Souslin trees. -/
private def Holds (N : CTM.{u}) : Prop :=
  ExistsQSetIn N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
    BoundingNumberEqAleph1In N.carrier ∧ ¬SplittingNumberEqAleph1In N.carrier ∧
    ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier

private theorem exists_ctm_souslin (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
    ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑)) :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ Holds N := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨F, ⟨U⟩⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  have hT := isCompanion_unsplit U
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb U.T)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hS := souslin_iteration_of_step (hT.allPic hb).proper (fun γ hγ K hK H hH hTK ↦
    F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (U.supplies.mono fun _ _ h ↦ h.souslin) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
  refine ⟨M.extend _ hG, ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩,
    hT.last_model hb hGCH hbf hbs (fun α hα ↦ ?_) hG⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ mix_of_notMem _ (U.supplies.mono fun _ _ h ↦ h.unsplit) hβ
    (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK⟩

private theorem exists_ctm_noSouslin (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
    ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑)) :
    ∃ N : CTM.{u}, ¬ExistsBinarySouslinTreeIn N.carrier ∧ Holds N := by
  obtain ⟨M, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨F, ⟨U⟩⟩ := hF M hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hT := isCompanion_trees U hb hk
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb (withTrees hb hk U.T)) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
  refine ⟨M.extend _ hG, not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
    (hT.small_conditions hb hCH) (usesTrees_mix hb hk (isFunction_of_isFunc hbf)) hbf hbs hG,
    hT.last_model hb hGCH hbf hbs (fun α hα ↦ ?_) hG⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ ((sameStage_withSplitting hb ⟨hbf, hbs⟩ hβ hβb).trans
    (sameStage_withTrees hb hk ⟨hbf, hbs⟩ hβ hβb)).stage
      (U.supplies.mono fun _ _ h ↦ h.unsplit) hβ hK⟩

private theorem Holds.realised {N : CTM.{u}} (h : Holds N) {sh : Bool}
    (hT : sh ↔ ¬ExistsBinarySouslinTreeIn N.carrier) :
    (UniverseProfile.withQSet false false true false true false false sh).Realised.{u} := by
  obtain ⟨hQ, hcov, hb, hs, hc, hp⟩ := h
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine UniverseProfile.realised_withQSet N ?_ hT hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [UniverseProfile.withQSet, UniverseProfile.withTree, *]

/-- If splitting posets and iterands which add unsplit reals exist over models of GCH, then it is
consistent that `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there are an uncountable `Q`-set and
a Souslin tree. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑)) :
    (UniverseProfile.withQSet false false true false true false false false).Realised.{u} := by
  obtain ⟨N, hT, h⟩ := exists_ctm_souslin hF
  exact h.realised (by simp [hT])

/-- If splitting posets and iterands which add unsplit reals exist over models of GCH, then it is
consistent that `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there is an uncountable `Q`-set and
there are no Souslin trees. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_noSouslin_of
    (hF : ∀ M : CTM.{u}, GCHIn M.carrier →
      ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑)) :
    (UniverseProfile.withQSet false false true false true false false true).Realised.{u} := by
  obtain ⟨N, hT, h⟩ := exists_ctm_noSouslin hF
  exact h.realised (by simp [hT])

end TopologyByExample.Forcing.FiniteNorm
