/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.JointProfiles.OneBoundModels
public import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.Iteration
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows

/-!
# Localisation below one bound in the model with measured creatures

The iteration of Laver forcing and of splitting posets with measured creatures localises functions
below the bounds of the parameters. So its last model, in which there is an uncountable `Q`-set and
Borel's conjecture holds, has localisation below one bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation LaverAlternation
open PartitionForcing hiding stagePoset

/-- An alternation of Laver forcing and of splitting posets has localisation below one bound. -/
theorem LaverAlternation.IsAlternation.oneBoundLocalizationIn {M : CTM.{u}}
    {F : CreatureModel.SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
    (hS : IsAlternation F S) (h𝒲 : F.𝒲 = CreatureQSet.widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    OneBoundLocalizationIn (M.extend _ hG).carrier := by
  have hprop := hS.allPic.proper
  have h := CreatureQSet.localizesIn_iteration (𝒲 := F.𝒲) F.bound_width F.bound_pow
    ⟨_, F.bound_P⟩ hprop (fun γ hγ K hK H hH ↦ by
      have hMN := subset_genericExtension (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ))
        hK.one_mem
      have hlav (hQ : HasLaverProperty ((csIterStageQ M S hγ).eval hK)) :=
        ((hQ H hH).of_subset hMN).localizesIn F.𝒲 F.𝓑
      rcases hS.stage γ hγ K hK with h | ⟨hd, hg, h⟩ | ⟨hT, hTS, h⟩ | h
      · exact hlav (h ▸ hasLaverProperty_laver)
      · exact (h ▸ F.localizes _ hMN hd hg : ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
          CreatureQSet.LocalizesIn F.𝒲 F.𝓑 (M.extend _ hK).carrier
            ((M.extend _ hK).extend _ hH).carrier) H hH
      · exact hlav (h ▸ hasLaverProperty_of_totallyProper
          (PartitionQSet.totallyProper_souslinTree hT hTS))
      · exact hlav (h ▸ hasLaverProperty_of_totallyProper (MeasuredModel.totallyProper_one _)))
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) (ZFSet.mem_insert _ _)
    hG
  rw [h𝒲, h𝓑] at h
  exact h.oneBoundLocalizationIn (subset_genericExtension _ hG.one_mem) hCH
    (PartitionForcing.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG)

namespace UniverseProfile

/-- Localisation below one bound with an uncountable `Q`-set, Borel's conjecture,
`𝔰, cov(ℳ) = ℵ₁` and `𝔟, 𝔡, non(ℳ) > ℵ₁`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_measured_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨ι, r, U, hB⟩ := MeasuredModel.exists_isBase hCH
  obtain ⟨D, r', h, h1, h2, h3, h4, h5, h6, F, h𝒲, h𝓑, -, s, hs, hF⟩ :=
    MeasuredQSet.exists_measuredSplitting_of hB.isFamily hB.avoiding
  have hD : MeasuredModel.IsMeasured M U D := ⟨⟨ι, r, hB⟩, h2, ⟨r', h, h1, h3⟩, h4, h5, h6⟩
  obtain ⟨S, hS, hT⟩ : ∃ S, IsAlternation F S ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
    cases sh
    · obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
      obtain ⟨S, hS, hT⟩ := exists_alternation_souslin (hM.gch rfl) F
      exact ⟨S, hS, fun G hG ↦ iff_of_false Bool.false_ne_true (not_not_intro
        ⟨W, subset_genericExtension _ hG.one_mem hW, hT W hW hWT G hG⟩)⟩
    · obtain ⟨S, hS, hT⟩ := exists_alternation_noSouslin (hM.gch rfl) F
      exact ⟨S, hS, fun G hG ↦ iff_of_true rfl (hT G hG)⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel splittingKeeps hCH hD hF hS hG
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hS.last G hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (hT G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hS.oneBoundLocalizationIn h𝒲 h𝓑 hCH hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-- The profile `realised_qSet_measured` with localisation below one bound. -/
theorem realised_qSet_measured_localization : ∃ N : CTM.{u},
    (withQSet true true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_measured_localization false

/-- The profile `realised_qSet_measured_noSouslin` with localisation below one bound. -/
theorem realised_qSet_measured_noSouslin_localization : ∃ N : CTM.{u},
    (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_measured_localization true

assert_standard_axioms realised_qSet_measured_localization
assert_standard_axioms realised_qSet_measured_noSouslin_localization

end UniverseProfile

end TopologyByExample.Forcing
