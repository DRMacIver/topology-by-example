/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.JointProfiles.OneBoundInternal
import TopologyByExample.Forcing.JointProfiles.OneBoundTower

/-!
# Localisation below one bound with an uncountable `Q`-set

The iterations of splitting posets which give an uncountable `Q`-set and `cov(ℳ) = ℵ₁` localise the
functions below bounds which grow much faster than the widths of the slaloms. So localisation below
one bound holds in these models. We realise each profile together with `𝔠 = ℵ₂` and this principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing ProperPreservation

/-- An iteration of a splitting poset and of iterands which localise functions has localisation
below one bound. -/
theorem CreatureModel.SplittingPoset.IsLocalizing.oneBoundLocalizationIn {M : CTM.{u}}
    {F : CreatureModel.SplittingPoset M} {T : CSIterSpec M (aleph2In M.carrier)}
    (hT : F.IsLocalizing T) (h𝒲 : F.𝒲 = CreatureQSet.widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) (hCH : CHIn M.carrier) {b : ZFSet.{u}}
    (hb : b ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert _ _)) G) :
    OneBoundLocalizationIn (M.extend _ hG).carrier := by
  have hprop := (hT.allPic hb).proper
  have h := CreatureQSet.localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hprop
    (fun γ hγ K hK H hH ↦ F.withSplitting_stage hb
      (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg) hT.localizes hγ hK H hH)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) (ZFSet.mem_insert _ _)
    hG
  rw [h𝒲, h𝓑] at h
  exact h.oneBoundLocalizationIn (subset_genericExtension _ hG.one_mem) hCH
    (ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG)

namespace UniverseProfile

/-- Localisation below one bound with `𝔰, 𝔟, cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁` and an
uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_splitting_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, h𝒲, h𝓑, hT, hc, h⟩ := exists_qSet_splitting.{u} sh
  exact ⟨_, h, hc, hT.toIsLocalizing.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG⟩

/-- Localisation below one bound with `𝔟, cov(ℳ) = ℵ₁` and `𝔰, 𝔡, non(ℳ) > ℵ₁` and an
uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_unsplit_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false false true false true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, F, b, hb, T, G, hG, hM, -, h𝒲, h𝓑, hT, hc, h⟩ := exists_qSet_unsplit.{u} sh
  exact ⟨_, h, hc, hT.oneBoundLocalizationIn h𝒲 h𝓑 hM.ch hb hG⟩

/-- Localisation below one bound with `cov(ℳ) = ℵ₁` and `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁` and an
uncountable `Q`-set. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_borel_localization (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, D, F, b, hb, T, G, hG, hM, hB, hT, hc, h⟩ := exists_qSet_borel.{u} sh
  have hA := CreatureTower.isEvenPart_towerSpec (M := M)
  have hU := hA.usesSteps (F := F) hb hT
  exact ⟨_, h, hc, CreatureTower.oneBoundLocalizationIn_of_tower hU CreatureTower.spaced_evens
    ⟨_, omega_subset_alephNatIn 2 ZFSet.omega_zero, CreatureTower.empty_mem_evens
      (omega_subset_alephNatIn 2 ZFSet.omega_zero)⟩ (hA.allPic hb hT) hM.ch hG
    (CreatureTower.capturesTower hU CreatureTower.spaced_evens (hT.localizesBelow hb hB.1) hG)⟩

/-- The profile `realised_qSet_splitting` with localisation below one bound. -/
theorem realised_qSet_splitting_localization : ∃ N : CTM.{u},
    (withQSet true false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_splitting_localization false

/-- The profile `realised_qSet_splitting_noSouslin` with localisation below one bound. -/
theorem realised_qSet_splitting_noSouslin_localization : ∃ N : CTM.{u},
    (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_splitting_localization true

/-- The profile `realised_qSet_unsplit` with localisation below one bound. -/
theorem realised_qSet_unsplit_localization : ∃ N : CTM.{u},
    (withQSet false false true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_unsplit_localization false

/-- The profile `realised_qSet_unsplit_noSouslin` with localisation below one bound. -/
theorem realised_qSet_unsplit_noSouslin_localization : ∃ N : CTM.{u},
    (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_unsplit_localization true

/-- The profile `realised_qSet_borel` with localisation below one bound. -/
theorem realised_qSet_borel_localization : ∃ N : CTM.{u},
    (withQSet false true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_borel_localization false

/-- The profile `realised_qSet_borel_noSouslin` with localisation below one bound. -/
theorem realised_qSet_borel_noSouslin_localization : ∃ N : CTM.{u},
    (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier :=
  exists_qSet_borel_localization true

assert_standard_axioms realised_qSet_splitting_localization
assert_standard_axioms realised_qSet_splitting_noSouslin_localization
assert_standard_axioms realised_qSet_unsplit_localization
assert_standard_axioms realised_qSet_unsplit_noSouslin_localization
assert_standard_axioms realised_qSet_borel_localization
assert_standard_axioms realised_qSet_borel_noSouslin_localization

end UniverseProfile

end TopologyByExample.Forcing
