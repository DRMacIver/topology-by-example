/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.MathiasPair
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.MathiasStage
import TopologyByExample.Forcing.UltrafilterTower.PPointTower

/-!
# A large tower family and an ultrafilter tower by three strict forcings

Complete the construction of `ShortMathias.Model` over the common ground.
In the last extension the cardinal preservation result gives a large tower
family. Equality of the sets of reals preserves the ultrafilter tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open UniverseProfile TowerFamily

theorem builds_sacks_towerFamily_ultrafilterTower :
    CTM.Builds Ground.{u} fun N ↦ (withTree false true false false false false false true).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier ∧
      UltrafilterTowerIn N.carrier := by
  refine builds_mathiasStage.step fun W h ↦ ?_
  obtain ⟨P, hP⟩ := next_of_pair W h.cell h.pair (by simp) (by simp)
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hs, hWN, hrow⟩ := hP G hG
  have hc := hWN.lastStep.continuumEqAleph2In h.continuum
  exact ⟨hs, hrow, hc, h.towers _ hWN.keepsCardinals hc,
    hWN.lastStep.sameReals.ultrafilterTowerIn h.ultrafilter⟩

theorem realised_sacks_towerFamily_ultrafilterTower :
    CTM.ByRecipe fun N : CTM.{u} ↦ (withTree false true false false false false false true).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier ∧
      UltrafilterTowerIn N.carrier :=
  byRecipe builds_sacks_towerFamily_ultrafilterTower

end TopologyByExample.Forcing.Signed
