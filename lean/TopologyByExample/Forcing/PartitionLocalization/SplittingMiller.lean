/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.LocalTests
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.Unsplit
import TopologyByExample.Forcing.Universe.Borel

/-!
# Localisation below one bound with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`

We alternate splitting posets with Miller forcing, over a model of the diamond principle with
`2^ℵ₁ > ℵ₂`. Both iterands localise functions and preserve the sets of intervals which are closed
under shrinking. In the last model `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, localisation below one bound
holds, and there is no uncountable `Q`-set. A Souslin tree of the ground model remains, or we add
iterands which destroy all Souslin trees. A last step gives `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile CreatureModel
open PartitionForcing.Different PartitionPromise
open PartitionForcing hiding stagePoset

section Stages

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- The iterand preserves the sets of intervals of the ground model which are closed under
shrinking. -/
@[expose] def PreservesIntervals (M N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ p ∈ M.carrier, IsTripleCode p → RowPreservingOn N.carrier Q (intervalRows p) (shrinking p)

variable (F) in
/-- The splitting posets preserve the sets of intervals which are closed under shrinking. -/
theorem supplies_preservesIntervals {b : ZFSet.{u}} (hb : b ∈ M.carrier) :
    Supplies (F.E.spec hb) (PreservesIntervals M) :=
  F.E.supplies_spec hb fun N hN _ _ hd hg _ hpM hp ↦
    rowPreservingOn_intervals (F.isPicIn N hN hd hg).proper (F.bounding N hN hd hg) (hN hpM) hp

/-- **The last model of an iteration with splitting posets and unbounded reals.** The iterands
localise functions and preserve the sets of intervals closed under shrinking, and splitting posets
and iterands which add unbounded functions occur at arbitrarily late stages. -/
theorem last_model_splitting_unbounded (hCH : CHIn M.carrier) (hAll : AllPic S)
    (hL : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      F.Localizes (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hr : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesIntervals M (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hm : Cofinally S F.MeagreIfAvoiding) (hu : Cofinally S AddsUnbounded)
    (ha : Cofinally S AddsReal)
    (h𝒲 : F.𝒲 = CreatureQSet.widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    InvariantValues (M.extend _ hG).carrier true false true false true false false ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      OneBoundLocalizationIn (M.extend _ hG).carrier := by
  have hf := Bool.false_ne_true
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  obtain ⟨hbd, hsp⟩ := csIter_bounding_splitting hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hpM hp
    (fun γ hγ K hK ↦ hr γ hγ K hK p hpM hp) (ZFSet.mem_insert _ _) hG
  refine ⟨.of_large (iff_of_true rfl hsp) (iff_of_false hf (not_not_intro hbd))
      (iff_of_false hf (not_not_intro (meagreCoveringEqAleph1In_of_stages hAll hL hG)))
      (iff_of_true rfl
        (SplittingPoset.not_meagreUniformityEqAleph1In_of_stages hAll hL hCH hm hG))
      (hAll.not_dominating hCH hG hu) (not_borelIn_of_boundingNumberEqAleph1In hbd),
    hAll.continuumEqAleph2In hCH hG ha,
    SplittingPoset.oneBoundLocalizationIn_of_stages hAll hL h𝒲 h𝓑 hCH hG⟩

end Stages

/-- A ground model with `2^ℵ₁ > ℵ₂` and splitting posets which localise functions for the classes of
the parameters. -/
private theorem exists_ground' : ∃ (M : CTM.{u}) (F : SplittingPoset M),
    IsGround M.carrier true ∧ F.𝒲 = CreatureQSet.widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨E⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts E)
  exact ⟨M, F, hM, h𝒲, h𝓑⟩

private theorem supplies_miller_preservesIntervals {M : CTM.{u}} (F : SplittingPoset M) :
    Supplies (millerIterSpec M) (PreservesIntervals M) :=
  fun β hβ P ho Q h₁ h₂ h₃ K hK p hpM hp ↦
    (isPartner_miller F).rows p hpM hp β hβ P ho Q h₁ h₂ h₃ K hK

/-- **Splitting posets and Miller forcing with a Souslin tree, with the profile.** The model `N` is
obtained by a last step from the extension of `M` by the iteration which alternates splitting posets
with Miller forcing. -/
theorem exists_splitting_miller_tree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (alternate (F.E.spec hb) (millerIterSpec M))
        (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, hM, h𝒲, h𝓑⟩ := exists_ground'.{u}
  have hCH := hM.ch
  have hb := empty_mem M.carrier
  have hs := isPartner_miller F
  have hAll : AllPic (alternate (F.E.spec hb) (millerIterSpec M)) :=
    allPic_alternate (F.supplies_isPicIn hb) hs.pic
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (F.E.spec hb) (millerIterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, hc, hl⟩ := last_model_splitting_unbounded (F := F) hCH hAll
    (fun _ hγ _ hK ↦ alternate_stage (Φ := F.Localizes) (F.supplies_localizes hb) hs.localizes
      hγ hK)
    (fun _ hγ _ hK ↦ alternate_stage (supplies_preservesIntervals F hb)
      (supplies_miller_preservesIntervals F) hγ hK)
    (F.supplies_meagreIfAvoiding hb).cofinally_left
    supplies_miller_addsUnbounded.cofinally_right
    (supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N).cofinally_right h𝒲 h𝓑 hG
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (F.supplies_preservesSouslin hb)
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨M, F, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn hl⟩

/-- **Splitting posets and Miller forcing without Souslin trees, with the profile.** Splitting
posets are used at limit stages, Miller forcing at the other even stages, and the poset destroying
Souslin trees at the odd stages. The model `N` is obtained by a last step from the extension of
`M`. -/
theorem exists_splitting_miller_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (souslinFree (limitMix (F.E.spec hb) (millerIterSpec M)))
        (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, hM, h𝒲, h𝓑⟩ := exists_ground'.{u}
  have hCH := hM.ch
  have hb := empty_mem M.carrier
  have hs := isPartner_miller F
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (souslinFree (limitMix (F.E.spec hb) (millerIterSpec M))) :=
    allPic_souslinFree (supplies_limitMix (F.supplies_isPicIn hb) hs.pic)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix (F.E.spec hb) (millerIterSpec M))) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, hc, hl⟩ := last_model_splitting_unbounded (F := F) hCH hAll
    (fun _ hγ _ hK ↦ alternate_stage (Φ := F.Localizes)
      (supplies_limitMix (F.supplies_localizes hb) hs.localizes)
      (F.supplies_localizes_of_slalom ((supplies_treePoset_totallyProper hκ ho).mono
        fun _ _ h _ hH ↦ slalom_of_totallyProper h hH)) hγ hK)
    (fun _ hγ _ hK ↦ alternate_stage (supplies_limitMix (supplies_preservesIntervals F hb)
      (supplies_miller_preservesIntervals F)) ((supplies_treePoset_rowPreserving hκ ho).mono
        fun _ _ h p _ _ ↦ RowHitting.RowPreservingFor.on (h (intervalRows p))) hγ hK)
    (F.supplies_meagreIfAvoiding hb).cofinally_limit
    supplies_miller_addsUnbounded.cofinally_nonlimit
    (supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N).cofinally_nonlimit h𝒲 h𝓑 hG
  have hS := hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys (M := M) hκ ho).cofinally_right
      (A := limitMix (F.E.spec hb) (millerIterSpec M)) α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  obtain ⟨N, hN, h⟩ := exists_withoutTree_of_power power _ (hv.cell_withoutTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))) hS hc
  exact ⟨M, F, _, hb, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.sameReals.oneBoundLocalizationIn hl⟩

namespace UniverseProfile

/-- The profile with a Souslin tree and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, with `2^ℵ₁ > 𝔠` (if
`power` is true) or `2^ℵ₁ = 𝔠`, together with localisation below one bound. -/
theorem exists_splitting_tree_power_localization (power : Bool) : ∃ N : CTM.{u},
    (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, G, hG, N, -, -, -, h⟩ := exists_splitting_miller_tree.{u} power
  exact ⟨N, h⟩

/-- The profile without Souslin trees and with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, together with
localisation below one bound. -/
theorem exists_splitting_noTree_localization (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, G, hG, N, -, -, -, h⟩ := exists_splitting_miller_noTree.{u} power
  exact ⟨N, h⟩

assert_standard_axioms exists_splitting_tree_power_localization
assert_standard_axioms exists_splitting_noTree_localization

end UniverseProfile

end TopologyByExample.Forcing
