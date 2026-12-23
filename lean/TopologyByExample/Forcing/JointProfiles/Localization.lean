/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.JointProfiles.Localize

/-!
# Bounded localisation and the slalom property with full profiles

The Laver, Mathias, Miller and Sacks iterations, with or without the poset destroying Souslin
trees, give models of bounded localisation by `ℵ₁` slaloms. The last step of each construction,
which forces with a Souslin tree or collapses the power set of `ω₁`, preserves it. So each profile
of these models is realised together with `𝔠 = ℵ₂` and bounded localisation. In the Sacks models
`𝔡 = ℵ₁`, and the slalom property holds too.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- The slalom property holds in the Sacks model. -/
theorem slalomPropertyIn_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    SlalomPropertyIn (M.extend _ hG).carrier :=
  AllLaver.slalomPropertyIn supplies_sacks_hasLaverProperty.stage allPic_sacks hCH hG
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- Alternating a poset with the Laver property with the poset destroying Souslin trees gives the
slalom property if `𝔡 = ℵ₁` in the last model. -/
theorem slalomPropertyIn_souslinFree {A : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAL : Supplies A fun _ Q ↦ HasLaverProperty Q)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G)
    (hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier) :
    SlalomPropertyIn (M.extend _ hG).carrier :=
  (allLaver_alternate hAL (supplies_treePoset_hasLaverProperty _ _)).slalomPropertyIn
    (allPic_souslinFree hA) hCH hG hd

namespace UniverseProfile

/-- The profile of the Laver model is realised with `𝔠 = ℵ₂` and bounded localisation. -/
theorem exists_laver_tree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_laver hM.ch hG)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_laver_localization :
    ∃ N : CTM.{u}, (withTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_laver_tree_localization false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ > 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_laver_power_localization :
    ∃ N : CTM.{u}, (withTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_laver_tree_localization true

/-- The profile of the Laver model, without Souslin trees, is realised with `𝔠 = ℵ₂` and bounded
localisation. -/
theorem exists_laver_noTree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_noTree.{u} power
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_laver_hasLaverProperty hG)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_laver_noTree_localization :
    ∃ N : CTM.{u}, (withoutTree false true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_laver_noTree_localization false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with `2^ℵ₁ > 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_laver_noTree_power_localization :
    ∃ N : CTM.{u}, (withoutTree true true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_laver_noTree_localization true

/-- The profile of the Mathias model is realised with `𝔠 = ℵ₂` and bounded localisation. -/
theorem exists_mathias_tree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_mathias hM.ch hG)⟩

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_mathias_localization :
    ∃ N : CTM.{u}, (withTree false false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_mathias_tree_localization false

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ > 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_mathias_power_localization :
    ∃ N : CTM.{u}, (withTree true false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_mathias_tree_localization true

/-- The profile of the Mathias model, without Souslin trees, is realised with `𝔠 = ℵ₂` and bounded
localisation. -/
theorem exists_mathias_noTree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_noTree.{u} power
  have hA : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA
        supplies_mathias_hasLaverProperty hG)⟩

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_mathias_noTree_localization :
    ∃ N : CTM.{u}, (withoutTree false false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_mathias_noTree_localization false

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ > 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_mathias_noTree_power_localization :
    ∃ N : CTM.{u}, (withoutTree true false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_mathias_noTree_localization true

/-- The profile of the Miller model is realised with `𝔠 = ℵ₂` and bounded localisation. -/
theorem exists_miller_tree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_miller hM.ch hG)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_miller_localization :
    ∃ N : CTM.{u}, (withTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_miller_tree_localization false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ > 𝔠 = ℵ₂` and bounded localisation. -/
theorem realised_miller_power_localization :
    ∃ N : CTM.{u}, (withTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_miller_tree_localization true

/-- The profile of the Miller model, without Souslin trees, is realised with `𝔠 = ℵ₂` and bounded
localisation. -/
theorem exists_miller_noTree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_noTree.{u} power
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_miller_hasLaverProperty hG)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_miller_noTree_localization :
    ∃ N : CTM.{u}, (withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_miller_noTree_localization false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ > 𝔠 = ℵ₂`, no Souslin trees and bounded
localisation. -/
theorem realised_miller_noTree_power_localization :
    ∃ N : CTM.{u}, (withoutTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier :=
  exists_miller_noTree_localization true

/-- The profile of the Sacks model is realised with `𝔠 = ℵ₂` and slalom property and bounded
localisation. -/
theorem exists_sacks_tree_slalom (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.slalomPropertyIn (slalomPropertyIn_sacks hM.ch hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_sacks hM.ch hG)⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with `2^ℵ₁ = 𝔠 = ℵ₂`
and slalom property and bounded localisation. -/
theorem realised_sacks_slalom :
    ∃ N : CTM.{u}, (withTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_sacks_tree_slalom false

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with `2^ℵ₁ > 𝔠 = ℵ₂`
and slalom property and bounded localisation. -/
theorem realised_sacks_power_slalom :
    ∃ N : CTM.{u}, (withTree true true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_sacks_tree_slalom true

/-- The profile of the Sacks model, without Souslin trees, is realised with `𝔠 = ℵ₂` and slalom
property and bounded localisation. -/
theorem exists_sacks_noTree_slalom (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_noTree.{u} power
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    hN.dominatingNumberEqAleph1In_iff.mp
      (not_not.mp fun hd ↦ Bool.false_ne_true (h.largeDominating.mpr hd))
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.slalomPropertyIn
    (slalomPropertyIn_souslinFree hM.ch hA supplies_sacks_hasLaverProperty hG hd),
    hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_sacks_hasLaverProperty hG)⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with `2^ℵ₁ = 𝔠 = ℵ₂`,
no Souslin trees and slalom property and bounded localisation. -/
theorem realised_sacks_noTree_slalom :
    ∃ N : CTM.{u}, (withoutTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_sacks_noTree_slalom false

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with `2^ℵ₁ > 𝔠 = ℵ₂`,
no Souslin trees and slalom property and bounded localisation. -/
theorem realised_sacks_noTree_power_slalom :
    ∃ N : CTM.{u}, (withoutTree true true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier :=
  exists_sacks_noTree_slalom true

end UniverseProfile

assert_standard_axioms UniverseProfile.realised_laver_localization
assert_standard_axioms UniverseProfile.realised_laver_power_localization
assert_standard_axioms UniverseProfile.realised_laver_noTree_localization
assert_standard_axioms UniverseProfile.realised_laver_noTree_power_localization
assert_standard_axioms UniverseProfile.realised_mathias_localization
assert_standard_axioms UniverseProfile.realised_mathias_power_localization
assert_standard_axioms UniverseProfile.realised_mathias_noTree_localization
assert_standard_axioms UniverseProfile.realised_mathias_noTree_power_localization
assert_standard_axioms UniverseProfile.realised_miller_localization
assert_standard_axioms UniverseProfile.realised_miller_power_localization
assert_standard_axioms UniverseProfile.realised_miller_noTree_localization
assert_standard_axioms UniverseProfile.realised_miller_noTree_power_localization
assert_standard_axioms UniverseProfile.realised_sacks_slalom
assert_standard_axioms UniverseProfile.realised_sacks_power_slalom
assert_standard_axioms UniverseProfile.realised_sacks_noTree_slalom
assert_standard_axioms UniverseProfile.realised_sacks_noTree_power_slalom

end TopologyByExample.Forcing
