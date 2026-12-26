/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# The size of the power sets in the Miller and Sacks models

An iteration of length `ω₂` over a model of the generalised continuum hypothesis gives
`2^ℵ₁ = 𝔠`, and `2^𝔠` is less than `ℵ_ω`, if `𝔠 = ℵ₂` in the last model. The iterations of Miller
forcing and of Sacks forcing give `𝔠 = ℵ₂`. We also collect the invariants of the Sacks model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- Over a model of GCH, an iteration with `𝔠 = ℵ₂` in the last model gives `2^ℵ₁ = 𝔠` and
`2^𝔠 < ℵ_ω`. -/
theorem power_of_iteration (hM : GCHIn M.carrier) {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hSt : ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn (M.extend _ hG).carrier := by
  have hw := omega_mem (M := (M.extend _ hG).carrier)
  obtain ⟨h1, h0, h2⟩ := csIter_cardinal_upper_bounds _ (hAll.aleph2CC (gchIn_implies_chIn hM)) hSt
    (hAll.isProper_stage (ZFSet.mem_insert _ _)) hM hG
  exact ⟨hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem hw) h1
      hc.1,
    fun hGe ↦ isCardinalIn_alephOmegaIn.2 _ (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem (powersetIn_mem hw)) aleph3In_mem hGe
        (hasInjectionIn_trans (powersetIn_mem (powersetIn_mem hw)) (powersetIn_mem aleph2In_mem)
          aleph3In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn (powersetIn_mem hw)
            aleph2In_mem h0) h2))⟩

/-- The Miller iteration over a model of CH gives `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_miller (hCH : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (millerPrinciplesIn_miller M hCH hG).2.2.not_chIn,
    csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG⟩

/-- The Sacks iteration over a model of CH gives `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨sacksIter_aleph2_injects_powerset_omega M hCH hG,
    csIter_continuum_le _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG⟩

/-- The invariants of the Sacks model, with a Luzin set, a Sierpiński set and a Souslin tree. -/
theorem sacks_invariants (hD : DiamondIn M.carrier)
    (hG : IsGeneric (sacksIterPoset M) G) :
    DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      TowerNumberEqAleph1In (M.extend _ hG).carrier ∧
      MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ExistsLuzinSetIn (M.extend _ hG).carrier ∧ ExistsSierpinskiSetIn (M.extend _ hG).carrier ∧
      ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      ClosedPartitionIn (M.extend _ hG).carrier := by
  have hCH := diamondIn_implies_chIn hD
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  exact ⟨sacksIter_dominatingNumberEqAleph1In M hCH hG, sacksIter_boundingNumberEqAleph1In M hCH hG,
    sacksIter_splittingNumberEqAleph1In M hCH hG, sacksIter_towerNumberEqAleph1In M hCH hG,
    sacksIter_meagreCoveringEqAleph1In M hCH hG, sacksIter_meagreUniformityEqAleph1In M hCH hG,
    sacksIter_existsLuzinSetIn M hCH hG, sacksIter_existsSierpinskiSetIn M hCH hG,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      sacksIter_preserves_binarySouslinTree M hT hTS hG⟩, sacksIter_closedPartitionIn M hD hG⟩

end TopologyByExample.Forcing
