/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets

/-!
# Uncountable `Q`-sets and Silver forcing

The iterations of splitting posets with Miller forcing, or with iterands which add unsplit reals,
give models with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁`. At the stages without a task we
alternate the second iterand with Silver forcing. The profiles do not change, and every family of
`ℵ₁` infinite sets of natural numbers is split by one set. So `𝔯 = 𝔠 = ℵ₂`.

The proofs of the profiles repeat those in `Forcing/JointProfiles/CreatureQSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation Silver
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable (sh : Bool)

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = 𝔯 = non(ℳ)`, with the profile.** The
model is an iteration of splitting posets, of Miller forcing alternating with Silver forcing, and of
Souslin trees. No family of `ℵ₁` infinite sets of natural numbers is unsplit. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_splitting_silver :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsPartner T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false true false false sh).Holds (M.extend _ hG).carrier ∧
      ¬ MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hR := isPartner_alternate (isPartner_miller F) (isPartner_silver F)
  obtain ⟨T, hT, h, hcof⟩ : ∃ T, F.IsPartner T ∧ (∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)) ∧
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (F.withSplitting hb T) (alternate (millerIterSpec M) (niceSilver M)) β := by
    cases sh
    · exact ⟨_, hR, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hR.toIsLocalizing (CreatureTower.supplies_mix _
          (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N)
          supplies_niceSilver_preservesSouslin) hG)),
        fun β hβ h ↦ sameStage_withSplitting hb hB hβ h⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isPartner_withTrees hb hk hR
      exact ⟨_, hT, fun G hG ↦ iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG),
        fun β hβ h ↦ (sameStage_withSplitting hb hB hβ h).trans
          (sameStage_withTrees hb hk hB hβ h)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := h G hG
  obtain ⟨hm, hr⟩ := hfree.cofinally hcof
  have hAll := hT.allPic hb
  have hd := hAll.not_dominating hCH hG (hm _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd),
    hAll.not_millerReaping hCH hG (hr _ supplies_niceSilver_addsSplitting)⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰, 𝔯`, with the profile.** The model is an
iteration of splitting posets, of iterands which add unsplit reals alternating with Silver forcing,
and of Souslin trees. No family of `ℵ₁` infinite sets of natural numbers is unsplit. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_silver :
    ∃ (M : CTM.{u}) (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧
      F.IsLocalizing T ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet false false true false true false false sh).Holds (M.extend _ hG).carrier ∧
      ¬ MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hR := isCompanion_alternate (FiniteNorm.isCompanion_unsplit U) (isCompanion_silver F)
  obtain ⟨T, hT, h, hcof⟩ : ∃ T, FiniteNorm.IsCompanion F T ∧ (∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G),
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier)) ∧
      ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
        SameStage (F.withSplitting hb T) (alternate U.T (niceSilver M)) β := by
    cases sh
    · exact ⟨_, hR, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hR.toIsLocalizing (CreatureTower.supplies_mix _
          (U.supplies.mono fun _ _ h ↦ h.souslin) supplies_niceSilver_preservesSouslin) hG)),
        fun β hβ h ↦ sameStage_withSplitting hb hB hβ h⟩
    · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
      have hT := isCompanion_withTrees hb hk hR
      exact ⟨_, hT, fun G hG ↦ iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG),
        fun β hβ h ↦ (sameStage_withSplitting hb hB hβ h).trans
          (sameStage_withTrees hb hk hB hβ h)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have htree := h G hG
  obtain ⟨hu, hr⟩ := hfree.cofinally hcof
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2
    (hu _ (U.supplies.mono fun _ _ h ↦ h.unsplit)) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT.toIsLocalizing, hc, holds_withQSet ?_ htree hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd),
    (hT.allPic hb).not_millerReaping hCH hG (hr _ supplies_niceSilver_addsSplitting)⟩
  constructor <;> simp [withQSet, withTree, *]

namespace UniverseProfile

/-- The profiles with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, with
`𝔯 = 𝔠 = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_not_millerReaping : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, -, -, -, -, -, hc, h, hr⟩ := exists_qSet_splitting_silver.{u} sh
  exact ⟨_, h, hc, hr⟩

/-- The profiles with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with `𝔯 = 𝔠 = ℵ₂`. The
argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_not_millerReaping : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, -, -, -, -, -, hc, h, hr⟩ := exists_qSet_unsplit_silver.{u} sh
  exact ⟨_, h, hc, hr⟩

assert_standard_axioms exists_qSet_splitting_not_millerReaping
assert_standard_axioms exists_qSet_unsplit_not_millerReaping

end UniverseProfile

end TopologyByExample.Forcing
