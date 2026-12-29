/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallNsv
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallStage
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.NSVTower.Extension

/-!
# A σ-centred recipe preserving the tree and tower

Retain the old tree as well as the NSV preservation clause. This allows
one iteration to supply both the three-step NSV model and the intermediate
stage in the pair-of-trees model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall _root_.TopologyByExample.Forcing.SplittingColumns

theorem sigma_step (M : CTM.{u}) (hp : TallPowers M) :
    M.Next fun N ↦ M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      (∀ S ∈ M.carrier, IsBinarySouslinTreeIn M.carrier S → IsBinarySouslinTreeIn N.carrier S) ∧
      (ExistsSigmaCentredNSVTowerIn M.carrier → ExistsSigmaCentredNSVTowerIn N.carrier) ∧
      ColumnsStage N := by
  let I := narrow M.carrier
  obtain ⟨book, hb, hbf, raw, h, hhit⟩ := exists_sigma M hp.2
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  refine ⟨P, fun G hG ↦ ?_⟩
  have c := ColumnsStage.of_policy hp h.toPolicy hhit hG (h.reflects narrow_long hG)
    (pulls_centred (subset_genericExtension _ hG.one_mem I.W_mem))
  exact ⟨hp.strict hG c.splits.large, subset_genericExtension P hG.one_mem,
    ccc_aleph1In_eq M P h.ccc hG, fun _ hS hT ↦ h.preserves hG hS hT,
    fun hn ↦ hn.extend M P h.ccc hG, c⟩

theorem builds_sigma_columns_nsv :
    CTM.Builds Ground.{u} fun N ↦
      (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier := by
  refine builds_nsv.step fun M hg ↦ ?_
  obtain ⟨hp, ⟨S, hS, hT⟩, hn⟩ := hg
  obtain ⟨P, hP⟩ := sigma_step M hp
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨h, hMN, -, htree, hns, c⟩ := hP G hG
  have hst : ExistsBinarySouslinTreeIn (M.extend P hG).carrier := ⟨S, hMN hS, htree _ hS hT⟩
  have hma := fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hst
  have hcov := mt CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In c.tower
  exact ⟨h, UniverseProfile.holds_largeTowerNumber c.tower hcov hma false (by simp [hst]),
    fun h ↦ c.splits.large h.2, c.power, c.small, c.columns, c.reaping, hns hn⟩

/-- The model with a σ-centred NSV tower and a surviving Souslin tree. -/
theorem _root_.TopologyByExample.Forcing.Tall.exists_sigma_columns_nsv :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber false).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier :=
  (byRecipe builds_sigma_columns_nsv).exists_model

end TopologyByExample.Forcing.Signed
