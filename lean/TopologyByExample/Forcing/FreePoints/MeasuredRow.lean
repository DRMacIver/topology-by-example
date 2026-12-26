/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.FreePoints.Partners
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import TopologyByExample.Forcing.SuppliedRates.Base
import TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.SuppliedRates.TotallyProper
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.FreePoints.Iterand
import TopologyByExample.Forcing.FreePoints.LargeStages
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows

/-!
# An uncountable `Q`-set, free sets of points and Borel's conjecture

The alternation of Laver forcing with the splitting posets with measured creatures gives a model
with an uncountable `Q`-set, Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`. Totally proper posets
have the one-step properties which are used in the proof. So a freeing iterand can alternate with
Laver forcing at the stages without a task. The profile does not change, and every point family has
an uncountable free set of points.

The proof of the profile follows the one in `Forcing/MeasuredModel/Rows.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess
open CreatureModel CreatureTower LaverAlternation ProperPreservation ProperIteration MeasuredQSet
open RowHitting BoundedQSet
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}

attribute [local irreducible] OneStepR

/-- **The splitting number and Borel's conjecture after a longer alternation.** Suppose that each
iterand is one of the iterands of the alternation or is totally proper, that the names of the
conditions are small, and that Laver forcing is used arbitrarily late. Then `𝔰 = ℵ₁` and Borel's
conjecture hold in the last model. -/
theorem splitting_and_borel_of_totallyProper (hK : SplittingKeeps.{u}) (hCH : CHIn M.carrier)
    (hD : IsMeasured M U D) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) (hAll : AllPic S)
    (hB : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        S.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (hstage : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        IsIterand F (M.extend _ hK) (subset_genericExtension _ hK.one_mem)
          ((csIterStageQ M S hγ).eval hK) ∨
        TotallyProper (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hlaver : LaverStages S) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier := by
  have hprop := hAll.proper
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  obtain ⟨l, hl, -, h1, -, hreg, hpow⟩ :=
    SuppliedRates.exists_large_stages S (hAll.aleph2CC hCH) hB (empty_mem _)
  obtain ⟨z₁, hz₁, h₁⟩ := exists_values_step (hK.values M U D hD) hD.base hF
  obtain ⟨z₂, hz₂, h₂⟩ := exists_points_step (hK.points M U D hD) hF
  have h1K {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S hβ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hprop hβ hK
  obtain ⟨ι, r, hB⟩ := hD.base
  constructor
  · refine SuppliedRates.splittingNumberEqAleph1In_of_suppliedR hB
      (subset_genericExtension _ hG.one_mem) (h1K hκ hG)
      (SuppliedRates.suppliedR_base hB hprop hz₁ hl hreg (fun γ hγ K hK δ hδ ↦ ?_) hκ hG)
    have hr := hreg γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hstage γ hγ K hK with hQ | hQ
    · exact h₁ _ _ (h1K _ hK) δ hδ l hl hr h1' _ hQ (hpow γ hγ K hK)
    · have hI := hB.isIn hδ
      have hI' : (baseSystem M.carrier U δ).IsIn (M.extend _ hK).carrier :=
        ⟨hMN hI.A, hMN hI.W, hMN hI.bad, hMN hI.B, hMN hI.U, hMN hI.hit, hMN hI.X, hMN hI.K⟩
      obtain ⟨hA, hB'⟩ := SuppliedRates.baseSystem_mem_hered hI'.A (hMN hl) hr h1'
      exact SuppliedRates.oneStepR_pair_of_totallyProper hQ hI' (hMN hl) hr h1' hA hB'
  · refine borelIn_of_laverStages hAll hlaver hCH
      (TransitiveModel.pair_mem hz₂ PointKept.inclusions_mem) hl (fun γ hγ _ K hK ↦ ?_) hG
    have hr := hreg γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    refine ⟨hr, h1', fun k y hk hy ↦ ?_⟩
    rcases hstage γ hγ K hK with hQ | hQ
    · exact oneStepR_mono (h₂ _ _ (h1K _ hK) l hl hr h1' _ hQ (hprop γ hγ K hK)
        (hpow γ hγ K hK) k y hk hy) fst_mem
    · exact oneStepR_point_pair (hasLaverProperty_of_totallyProper hQ) hQ.isProperIn hy
        (hMN hl) hr h1'

end MeasuredModel

namespace UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation LaverAlternation RowHitting
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

/-- **An uncountable `Q`-set and free sets of points with Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ <
𝔟`.** Some model without Souslin trees has this profile, and in this model every point family has an
uncountable free set of points. The model is an iteration of splitting posets with measured
creatures, of the freeing iterand alternating with Laver forcing, and of Souslin trees. -/
theorem exists_qSet_measured_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := MeasuredModel.exists_isMeasured hCH
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hT := isLocalizing_withTrees hb hk
    (isLocalizing_alternate (hJ.isPartner F).toIsLocalizing (isLocalizing_laver F))
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withSplitting (F := F) hb hB hβ h).trans
      (sameStage_withTrees (R := alternate J (laverIterSpec M)) hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb _)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hL := (hfree.cofinally hcof).2 _ supplies_laver
  have hI : Supplies (withTrees hb hk (alternate J (laverIterSpec M))) fun N Q ↦
      ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ TotallyProper N.carrier Q := by
    refine supplies_withTrees hb hk ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_)
      (CreatureTower.supplies_mix _ (hJ.total.mono fun _ _ h _ ↦ .inr h)
        (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h)))
    by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · exact .inl (.tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
        (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
          (hg := hg) h))
    · exact .inl (.one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
        (hc := hc) (hg := hg) h))
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel_of_totallyProper splittingKeeps hCH hD hF
    hAll (fun γ P hcc hs ↦ by
      by_cases h : γ ∈ tasks M b
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_left h]
        exact F.E.names_small hcc hs F.small F.size
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_right h]
        exact hT.small γ P hcc hs)
    (fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
      fun N hN _ _ hd hg _ ↦ .inl (.split hd hg rfl)) hI hγ hK _)
    (fun α hα ↦ (hL α hα).imp fun _ ⟨hβ, hαβ, h⟩ ↦ ⟨hβ, hαβ, h hβ⟩) hG
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb (hM.gch rfl) hB.1 hB.2 hG fun h ↦
    hn (exists_notMeagre h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl
    (no_souslinTree_withTrees hb hk hT hkf hCH hB hG)) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hJ.pointFamiliesFreeIn hAll hCH (hT.small_conditions hb hCH) hfree
      hcof hG⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_qSet_measured_pointFamiliesFreeIn

end UniverseProfile

end TopologyByExample.Forcing
