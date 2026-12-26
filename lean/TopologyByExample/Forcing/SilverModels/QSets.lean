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
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hR := isPartner_alternate (isPartner_miller F) (isPartner_silver F)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing) hR
    (fun _ hk ↦ isPartner_withTrees hb hk hR) (CreatureTower.supplies_mix _
      supplies_miller_preservesSouslin supplies_niceSilver_preservesSouslin) sh
  obtain ⟨hm, hr⟩ := hfree.cofinally h
  obtain ⟨hc, hh⟩ := hT.holds hb (hM.gch rfl) hB hG (hm _ supplies_miller_addsUnbounded) hs
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT, hc, hh,
    (hT.allPic hb).not_millerReaping hM.ch hG (hr _ supplies_niceSilver_addsSplitting)⟩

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
  obtain ⟨D⟩ := exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hR := isCompanion_alternate (FiniteNorm.isCompanion_unsplit U) (isCompanion_silver F)
  obtain ⟨T, hT, h, G, hG, hs⟩ := F.exists_filler hb hM hB (fun _ h ↦ h.toIsLocalizing) hR
    (fun _ hk ↦ isCompanion_withTrees hb hk hR) (CreatureTower.supplies_mix _
      (U.supplies.mono fun _ _ h ↦ h.souslin) supplies_niceSilver_preservesSouslin) sh
  obtain ⟨hu, hr⟩ := hfree.cofinally h
  obtain ⟨hc, hh⟩ :=
    hT.holds hb (hM.gch rfl) hB hG (hu _ (U.supplies.mono fun _ _ h ↦ h.unsplit)) hs
  exact ⟨M, F, b, hb, T, G, hG, hM, hB, h𝒲, h𝓑, hT.toIsLocalizing, hc, hh,
    (hT.allPic hb).not_millerReaping hM.ch hG (hr _ supplies_niceSilver_addsSplitting)⟩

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
