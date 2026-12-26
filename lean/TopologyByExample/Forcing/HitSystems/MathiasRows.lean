/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
public import TopologyByExample.Forcing.HitSystems.Rows
import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.JointProfiles.TowerSteps
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.TightnessModels.MathiasSouslin
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.HitSystems.Mathias
import all TopologyByExample.Forcing.JointProfiles.IteratedStrongPPoint
import all TopologyByExample.Forcing.MillerModels.GroupingModels
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Models with `𝔰, 𝔟 > ℵ₁` and a countably compact dense system

Mathias forcing and Cohen forcing keep the systems of neighbourhoods on `ω₁` which are hit by single
points. So their iterations with countable support over a model of the diamond principle, alone or
alternating with the poset destroying Souslin trees, have countably compact dense systems of
neighbourhoods. We state this together with the profiles of these models, with `𝔠 = ℵ₂`, and with
the other principles known in them: there is no strong P-point, Miller grouping holds and, for
Mathias forcing alone, there is bounded localisation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different

variable {M : CTM.{u}}

/-- The iterands of the Mathias iteration keep systems which are hit by single points. -/
theorem SubOstaszewski.supplies_mathias_keepsHit : Supplies (mathiasIterSpec M) (KeepsHit 1) :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ fun _ hT hd hf _ hH ↦ isHitIn_mathias hT hd hf hH

/-- An iteration of length `ω₂` whose iterands keep towers has no strong P-points, over a model of
CH. -/
private theorem noStrongPPointIn_of_supplies {A : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAt : Supplies A KeepsTowers)
    (hG : IsGeneric (csIterPoset M A (ZFSet.mem_insert _ _)) G) :
    NoStrongPPointIn (M.extend _ hG).carrier :=
  have hAll : AllPic A := hA.stage
  noStrongPPointIn_of_freeIn hG hAll hCH fun _ hα _ hT h hf ↦
    freeIn_csIter hAll.proper hAt.stage hG hα hT h hf

/-- **The Mathias model with a Souslin tree and a countably compact dense system.** The model has
`cov(ℳ) = ℵ₁ < 𝔰, 𝔟`, Borel's conjecture, a Souslin tree and no uncountable `Q`-sets. It has
`𝔠 = ℵ₂` and a countably compact dense system of neighbourhoods on `ω₁`, no strong P-point, bounded
localisation and Miller grouping, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hCH, hN, h, hc, hd⟩ := exists_tree_hitSystem (fun M ↦ mathiasIterSpec M)
    (fun _ ↦ mathias_pic) (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)
    (fun _ ↦ supplies_mathias_keepsHit)
    (fun M hCH _ G hG ↦ .of_mathias (Mathias.not_splittingNumberEqAleph1In M hG hCH)
      (Mathias.not_boundingNumberEqAleph1In M hG hCH)
      (.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH))) power
  have hc' := Mathias.continuumEqAleph2In M hG hCH
  exact ⟨N, h, hc, hd, hN.noStrongPPointIn hc' (Mathias.noStrongPPointIn hG hCH),
    hN.boundedLocalizationIn (boundedLocalizationIn_mathias hCH hG),
    (hN.millerGroupingIn_iff hc').mpr
      (allPic_mathias.millerGroupingIn hCH mathias_grouping.atLimits hG)⟩

/-- **The Mathias model without Souslin trees and with a countably compact dense system.** The model
has `cov(ℳ) = ℵ₁ < 𝔰, 𝔟`, Borel's conjecture, no Souslin trees and no uncountable `Q`-sets. It has
`𝔠 = ℵ₂` and a countably compact dense system of neighbourhoods on `ω₁`, no strong P-point, bounded
localisation and Miller grouping, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_noTree.{u} power
  have hS := (souslinFree_spec hM.ch (hM.large rfl) mathias_pic
    (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
    (existsHitSystemIn_souslinFree le_rfl hM.diamond mathias_pic supplies_mathias_keepsHit
      hG)).existsCompactDenseSystemIn le_rfl,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch mathias_pic
      supplies_mathias_keepsTowers hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_alternate_treePoset _ _ hM.ch mathias_pic
      supplies_mathias_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr
      (souslinFree_millerGroupingIn hM.ch mathias_pic mathias_grouping hG)⟩

/-! ### Mathias and Cohen forcing -/

section Mix

variable {A B : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- What the first iterand supplies occurs cofinally in the combined iteration. -/
private theorem cofinally_mix_limit (h : Supplies A Φ) : Cofinally (limitMix A B) Φ := fun α hα ↦ by
  obtain ⟨β, hβ, hαβ, hl⟩ := exists_limit_stage hα
  refine ⟨β, hβ, hαβ, fun hβ _ hK ↦ ?_⟩
  have hs : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hl⟩
  refine h β hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)

/-- What the second iterand supplies occurs cofinally in the combined iteration. -/
private theorem cofinally_mix_succ (h : Supplies B Φ) : Cofinally (limitMix A B) Φ := fun α hα ↦ by
  have hβ := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 α hα
  refine ⟨_, hβ, fun _ ↦ ZFSet.mem_insert_of_mem _, fun hβ _ hK ↦ ?_⟩
  have hs : insert α α ∉ limits (aleph2In M.carrier) := fun h ↦
    ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))
  refine h _ hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [limitMix, mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [limitMix, mix, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [limitMix, mix, ite_eq_right hs]; rfl)

/-- What the first iterand supplies occurs at the limit stages of the combined iteration. -/
private theorem atLimits_mix (h : Supplies A Φ) : AtLimits (limitMix A B) Φ := fun β hβ hl _ hK ↦ by
  have hs : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hl⟩
  refine h β hβ _ rfl _ ?_ ?_ ?_ _ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [limitMix, mix, ite_eq_left hs]; rfl)

end Mix

private theorem mathiasCohen_pic :
    Supplies (mathiasCohenSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_limitMix mathias_pic (supplies_cohen_isPicIn M _ _)

private theorem mathiasCohen_addsReal : Supplies (mathiasCohenSpec M) AddsReal :=
  supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
    (supplies_cohen_addsReal M _ _)

private theorem mathiasCohen_keepsHit : Supplies (mathiasCohenSpec M) (KeepsHit 1) :=
  supplies_limitMix supplies_mathias_keepsHit (supplies_cohen_keepsHit _ _)

private theorem mathiasCohen_keepsTowers : Supplies (mathiasCohenSpec M) KeepsTowers :=
  supplies_limitMix supplies_mathias_keepsTowers (supplies_cohen_keepsTowers _ _)

/-- **Mathias and Cohen forcing with a Souslin tree and a countably compact dense system.** In the
model all of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are larger than `ℵ₁`, and there are a Souslin tree and no
uncountable `Q`-sets. It has `𝔠 = ℵ₂` and a countably compact dense system of neighbourhoods on
`ω₁`, no strong P-point and Miller grouping, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_cohen_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hCH, hN, h, hc, hd⟩ := exists_tree_hitSystem mathiasCohenSpec
    (fun _ ↦ mathiasCohen_pic) (fun _ ↦ mathiasCohen_addsReal)
    (fun M ↦ supplies_limitMix (supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)
      (supplies_cohen_preservesSouslin M _ _))
    (fun _ ↦ mathiasCohen_keepsHit)
    (fun M hCH hAll G hG ↦ by
      have hb := hAll.not_bounding hCH hG (cofinally_mix_limit supplies_mathias_addsDominating)
      have hs := hAll.not_splitting hCH hG (cofinally_mix_limit supplies_mathias_addsUnsplit)
      have hcov := hAll.not_meagreCovering hCH hG
        (cofinally_mix_succ (supplies_cohen_addsCohen M _ _))
      exact .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb)
        (iff_of_true rfl hcov)
        (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
        (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
        (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)) power
  have hAll : AllPic (mathiasCohenSpec M) := mathiasCohen_pic.stage
  have hc' := hAll.continuumEqAleph2In hCH hG mathiasCohen_addsReal.cofinally
  exact ⟨N, h, hc, hd, hN.noStrongPPointIn hc'
    (noStrongPPointIn_of_supplies hCH mathiasCohen_pic mathiasCohen_keepsTowers hG),
    (hN.millerGroupingIn_iff hc').mpr
      (hAll.millerGroupingIn hCH (atLimits_mix mathias_grouping) hG)⟩

/-- **Mathias and Cohen forcing without Souslin trees and with a countably compact dense system.**
In the model all of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are larger than `ℵ₁`, and there are no Souslin
trees and no uncountable `Q`-sets. It has `𝔠 = ℵ₂` and a countably compact dense system of
neighbourhoods on `ω₁`, no strong P-point and Miller grouping, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_mathias_cohen_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_cohen_noTree.{u} power
  have hS := (souslinFree_spec hM.ch (hM.large rfl) mathiasCohen_pic mathiasCohen_addsReal
    hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
    (existsHitSystemIn_souslinFree le_rfl hM.diamond mathiasCohen_pic mathiasCohen_keepsHit
      hG)).existsCompactDenseSystemIn le_rfl,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch mathiasCohen_pic
      mathiasCohen_keepsTowers hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_limitMix_millerGroupingIn hM.ch mathias_pic
      (supplies_cohen_isPicIn M _ _) mathias_grouping hG)⟩

end TopologyByExample.Forcing
