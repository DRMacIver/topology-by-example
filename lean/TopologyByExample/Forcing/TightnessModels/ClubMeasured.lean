/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
public import TopologyByExample.Forcing.TightnessModels.ClubAlternation
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.TightnessModels.FamilyTasks

/-!
# Uniformising towers with an uncountable `Q`-set and Borel's conjecture

The iteration of Laver forcing and splitting posets with measured creatures gives a model with an
uncountable `Q`-set, Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁`. At some of the stages without a task
we use the posets which code relations on the differences of a tower of the ground model. The
profile does not change, and there is a uniformising tower in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LaverAlternation MeasuredModel
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding part part_mem

variable {M : CTM.{u}} {F : SplittingPoset M} {K : ClubData M.carrier} {σ s b b' k : ZFSet.{u}}
  {T : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands of the iteration are suitable if those at the free stages are. -/
theorem clubStages_withSplitting (hb : b ∈ M.carrier)
    (hT : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q) :
    ClubStages F K (F.withSplitting hb T) := fun _ hγ _ hL ↦
  F.withSplitting_stage hb (Φ := fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q)
    (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦ .inl (.split hd hg rfl)) hT hγ hL _

/-- The posets for codes are suitable iterands. -/
theorem supplies_clubSpec_isClubIterand (hσ : Width M.carrier Num.s σ)
    (hs : Width M.carrier Num.s' s) (hb' : b' ∈ M.carrier) :
    Supplies (clubSpec K hσ hs hb') fun N Q ↦
      ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q :=
  (K.described hσ hs).supplies_spec hb' fun _ _ _ _ hc hg _ ↦ .inr ⟨_, _, hc, hg, rfl⟩

/-- Souslin trees are suitable iterands. -/
theorem supplies_treeSpec_isClubIterand (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    Supplies (treeSpec M hk hb) fun N Q ↦
      ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q := by
  refine (treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_
  by_cases h : IsTask N.carrier (aleph1In M.carrier)
      (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
  · exact .inl (.tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
      (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
        (hg := hg) h))
  · exact .inl (.one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
      (hc := hc) (hg := hg) h))

/-- All families given by codes avoid slaloms at all stages. -/
theorem avoidsAlong_withSplitting (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hb : b ∈ M.carrier) (hT : F.IsLocalizing T) :
    AvoidsAlong K (F.withSplitting hb T) := fun _ hβ _ hL ↦
  K.avoids (subset_genericExtension _ hL.one_mem)
    (PartitionForcing.iter_aleph1 (hT.allPic hb).proper hβ hL)
    (localizesIn_withSplitting hb h𝒲 h𝓑 hT hβ hL)

end LevelCoding

namespace UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LevelCoding LaverAlternation MeasuredModel
open TowerCoding (exists_servesFreeStages)
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

/-- **Uniformising towers with an uncountable `Q`-set, Borel's conjecture and
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟, 𝔡, non(ℳ)`.** The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_uniformisingTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsUniformisingTowerIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨U, K, hK, hU⟩ := exists_measuredClubData hCH
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed hK.facts
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s
  obtain ⟨b, hb, b', hb', hB, hfree⟩ := exists_servesFreeStages (hM.gch rfl)
  have hR := isLocalizing_withClubs K hσ hs hb' h𝒲 h𝓑 (isLocalizing_laver F)
  have hRI := supplies_withClubs K hσ hs hb'
    (supplies_clubSpec_isClubIterand (F := F) hσ hs hb')
    (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h))
  obtain ⟨T, hT, hTI, h, hS⟩ : ∃ T, F.IsLocalizing T ∧
      (Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsClubIterand F K N hN Q) ∧ (∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)) ∧
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (F.withSplitting hb T) (withClubs K hσ hs hb' (laverIterSpec M)) β := by
    cases sh
    · exact ⟨_, hR, hRI, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hR
          (supplies_withClubs_preservesSouslin K hσ hs hb'
            (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N)) hG)),
        fun β hβ h ↦ sameStage_withSplitting hb hB hβ h⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isLocalizing_withTrees hb hk hR
      exact ⟨_, hT, supplies_withTrees hb hk (supplies_treeSpec_isClubIterand hb hk) hRI,
        fun G hG ↦ iff_of_true rfl (no_souslinTree_withTrees hb hk hT hkf hCH hB hG),
        fun β hβ h ↦ (sameStage_withSplitting hb hB hβ h).trans
          (sameStage_withTrees hb hk hB hβ h)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := h G hG
  have hAll := hT.allPic hb
  have hbd := hAll.not_bounding hCH hG (cofinally_of_sameStage_clubs K hσ hs hb' hfree hS
    (supplies_laver.mono fun _ _ h ↦ h ▸ addsDominating_laver))
  have hlav : LaverStages (F.withSplitting hb T) := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := cofinally_of_sameStage_clubs K hσ hs hb' hfree hS supplies_laver α hα
    exact ⟨β, hβ, hαβ, h hβ⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb (hM.gch rfl) hB.1 hB.2 hG fun h ↦
    hn (exists_notMeagre h)
  have hstages := clubStages_withSplitting hb hTI
  have hav := avoidsAlong_withSplitting (K := K) h𝒲 h𝓑 hb hT
  have hsp := splittingNumberEqAleph1In_of_clubStages hK hU hF hAll.proper hstages hav hG
  have hBo := borelIn_of_clubStages hCH hK hF hAll hlav hstages hav hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ htree hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    existsUniformisingTowerIn_withSplitting K hσ hs hb hb' hCH h𝒲 h𝓑 hT hfree hS hG⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_qSet_measured_uniformisingTower

end UniverseProfile

end TopologyByExample.Forcing
