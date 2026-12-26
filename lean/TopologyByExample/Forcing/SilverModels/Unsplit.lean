/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
public import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
public import TopologyByExample.Forcing.SilverModels.QSets
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.FiniteNorm.AlternateBounding
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.FiniteNorm.Unbounded
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.JointProfiles.QSetLocalization
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Unsplit reals and Silver forcing

We alternate iterands which add unsplit reals with Silver forcing, over a model of the diamond
principle with `2^ℵ₁ > ℵ₂`. In the last model `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` and `𝔯 = 𝔠 = ℵ₂`, and there is
no uncountable `Q`-set. A Souslin tree remains, or we add iterands which destroy all Souslin trees.
All iterands localise functions, so localisation below one bound holds in these models. It also
holds in the models with an uncountable `Q`-set and Silver forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile Silver CreatureModel
open PartitionForcing hiding stagePoset
open PartitionForcing.Different PartitionPromise BoundedQSet

section Stages

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

/-- If all iterands localise functions, then `cov(ℳ) = ℵ₁` in the last model. -/
theorem meagreCoveringEqAleph1In_of_stages (hAll : AllPic S)
    (hL : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      F.Localizes (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := PartitionForcing.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hx := F.family.extend hsub h1
  refine (F.avoiding_extend hsub h1 (SplittingPoset.localizesIn_of_stages hAll hL _ hG)
    ).meagreCoveringEqAleph1In F.one_le_s' hx.mem fun l hl j ↦ ?_
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  exact ⟨a, (ha _).mpr rfl⟩

/-- **The last model of an iteration with unsplit reals and Silver forcing.** The iterands localise
functions and are almost bounding, and iterands which add unsplit reals and iterands which split
the infinite sets of the preceding model occur at arbitrarily late stages. -/
theorem last_model_unsplit_silver (hCH : CHIn M.carrier) (hAll : AllPic S)
    (hL : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      F.Localizes (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hb : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      FiniteNorm.AlmostBounding (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hu : Cofinally S FiniteNorm.AddsUnsplit) (hr : Cofinally S AddsSplitting)
    (h𝒲 : F.𝒲 = CreatureQSet.widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    InvariantValues (M.extend _ hG).carrier false false true false true false false ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ ¬ MillerReapingIn (M.extend _ hG).carrier ∧
      OneBoundLocalizationIn (M.extend _ hG).carrier := by
  have hf := Bool.false_ne_true
  have hs := hAll.not_splitting hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hu α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ (h hβ K hK).not_split⟩
  have hbd := FiniteNorm.boundingNumberEqAleph1In_iteration hCH hAll.proper hb
    (ZFSet.mem_insert _ _) hG
  refine ⟨.of_large (iff_of_false hf hs) (iff_of_false hf (not_not_intro hbd))
      (iff_of_false hf (not_not_intro (meagreCoveringEqAleph1In_of_stages hAll hL hG)))
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
      (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
      (not_borelIn_of_boundingNumberEqAleph1In hbd),
    hAll.continuumEqAleph2In hCH hG fun α hα ↦ ?_, hAll.not_millerReaping hCH hG hr,
    SplittingPoset.oneBoundLocalizationIn_of_stages hAll hL h𝒲 h𝓑 hCH hG⟩
  obtain ⟨β, hβ, hαβ, h⟩ := hr α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ (h hβ K hK).addsReal⟩

end Stages

/-- A ground model with `2^ℵ₁ > ℵ₂`, and iterands which add unsplit reals and localise functions for
the classes of splitting posets. -/
private theorem exists_ground : ∃ (M : CTM.{u}) (F : SplittingPoset M),
    IsGround M.carrier true ∧ F.𝒲 = CreatureQSet.widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨E⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts E)
  exact ⟨M, F, hM, h𝒲, h𝓑, h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M⟩

/-- **Unsplit reals and Silver forcing with a Souslin tree, with the profile.** The model `N` is
obtained by a last step from the extension of `M` by the iteration which alternates iterands adding
unsplit reals with Silver forcing. No family of `ℵ₁` infinite sets of natural numbers is unsplit,
and localisation below one bound holds. -/
theorem exists_unsplit_silver_tree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑)
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M (alternate U.T (niceSilver M))
        (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, hM, h𝒲, h𝓑, ⟨U⟩⟩ := exists_ground.{u}
  have hCH := hM.ch
  have hs := isCompanion_silver F
  have hAll : AllPic (alternate U.T (niceSilver M)) :=
    allPic_alternate (U.supplies.mono fun _ _ h ↦ h.isPicIn) hs.pic
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate U.T (niceSilver M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, hc, hr, hl⟩ := last_model_unsplit_silver (F := F) hCH hAll
    (fun _ hγ _ hK ↦ alternate_stage (Φ := F.Localizes)
      (U.supplies.mono fun _ _ h ↦ h.localizes) hs.localizes hγ hK)
    (fun _ hγ _ hK ↦ alternate_stage (Φ := fun N Q ↦ FiniteNorm.AlmostBounding N.carrier Q)
      (U.supplies.mono fun _ _ h ↦ h.almostBounding) hs.almostBounding hγ hK)
    (U.supplies.mono fun _ _ h ↦ h.unsplit).cofinally_left
    supplies_niceSilver_addsSplitting.cofinally_right h𝒲 h𝓑 hG
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (U.supplies.mono fun _ _ h ↦ h.souslin)
      supplies_niceSilver_preservesSouslin hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨M, F, U, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.millerReapingIn_iff.not.mpr hr, hN.sameReals.oneBoundLocalizationIn hl⟩

/-- **Unsplit reals and Silver forcing without Souslin trees, with the profile.** Iterands which add
unsplit reals are used at limit stages, Silver forcing at the other even stages, and the poset
destroying Souslin trees at the odd stages. The model `N` is obtained by a last step from the
extension of `M`. No family of `ℵ₁` infinite sets of natural numbers is unsplit, and localisation
below one bound holds. -/
theorem exists_unsplit_silver_noTree (power : Bool) :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑)
      (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (souslinFree (limitMix U.T (niceSilver M))) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, hM, h𝒲, h𝓑, ⟨U⟩⟩ := exists_ground.{u}
  have hCH := hM.ch
  have hs := isCompanion_silver F
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (souslinFree (limitMix U.T (niceSilver M))) :=
    allPic_souslinFree (supplies_limitMix (U.supplies.mono fun _ _ h ↦ h.isPicIn) hs.pic)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree
    (limitMix U.T (niceSilver M))) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨hv, hc, hr, hl⟩ := last_model_unsplit_silver (F := F) hCH hAll
    (fun _ hγ _ hK ↦ alternate_stage (Φ := F.Localizes)
      (supplies_limitMix (U.supplies.mono fun _ _ h ↦ h.localizes) hs.localizes)
      (F.supplies_localizes_of_slalom ((supplies_treePoset_totallyProper hκ ho).mono
        fun _ _ h _ hH ↦ slalom_of_totallyProper h hH)) hγ hK)
    (fun _ hγ _ hK ↦ alternate_stage (Φ := fun N Q ↦ FiniteNorm.AlmostBounding N.carrier Q)
      (supplies_limitMix (U.supplies.mono fun _ _ h ↦ h.almostBounding) hs.almostBounding)
      ((supplies_treePoset_givesBounding _ _).mono fun _ _ ↦ .of_givesBounding) hγ hK)
    (U.supplies.mono fun _ _ h ↦ h.unsplit).cofinally_limit
    supplies_niceSilver_addsSplitting.cofinally_nonlimit h𝒲 h𝓑 hG
  have hS := hAll.not_existsBinarySouslinTreeIn hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := (supplies_treePoset_destroys (M := M) hκ ho).cofinally_right
      (A := limitMix U.T (niceSilver M)) α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩
  obtain ⟨N, hN, h⟩ := exists_withoutTree_of_power power _ (hv.cell_withoutTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))) hS hc
  exact ⟨M, F, U, G, hG, N, hM, hc, hN, h, hN.continuumEqAleph2In hc,
    hN.millerReapingIn_iff.not.mpr hr, hN.sameReals.oneBoundLocalizationIn hl⟩

namespace UniverseProfile

/-- The profile with a Souslin tree and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with `𝔯 = 𝔠 = ℵ₂` and localisation
below one bound. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_unsplit_tree_not_millerReaping (power : Bool) : ∃ N : CTM.{u},
    (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, U, G, hG, N, -, -, -, h⟩ := exists_unsplit_silver_tree.{u} power
  exact ⟨N, h⟩

/-- The profile without Souslin trees and with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with `𝔯 = 𝔠 = ℵ₂` and
localisation below one bound. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_unsplit_noTree_not_millerReaping (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, U, G, hG, N, -, -, -, h⟩ := exists_unsplit_silver_noTree.{u} power
  exact ⟨N, h⟩

/-- The profiles of `exists_qSet_splitting_not_millerReaping` with localisation below one bound. -/
theorem exists_qSet_splitting_localization_not_millerReaping (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, h𝒲, h𝓑, hT, hc, h, hr⟩ :=
    exists_qSet_splitting_silver.{u} sh
  exact ⟨_, h, hc, hr, hT.toIsLocalizing.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG⟩

/-- The profiles of `exists_qSet_unsplit_not_millerReaping` with localisation below one bound. -/
theorem exists_qSet_unsplit_localization_not_millerReaping (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, h𝒲, h𝓑, hT, hc, h, hr⟩ :=
    exists_qSet_unsplit_silver.{u} sh
  exact ⟨_, h, hc, hr, hT.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG⟩

assert_standard_axioms exists_unsplit_tree_not_millerReaping
assert_standard_axioms exists_unsplit_noTree_not_millerReaping
assert_standard_axioms exists_qSet_splitting_localization_not_millerReaping
assert_standard_axioms exists_qSet_unsplit_localization_not_millerReaping

end UniverseProfile

end TopologyByExample.Forcing
