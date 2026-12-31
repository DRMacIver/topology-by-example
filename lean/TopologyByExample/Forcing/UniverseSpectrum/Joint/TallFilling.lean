/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Filling
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallStage
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.MixedIteration.Base

/-!
# Filling orders and splitting columns with continuum ℵ₃

Start with a recurrent filling family and use it as the parameter of the order test.
All σ-centred orders pass, as do the orders of Souslin trees. The order associated to the
family itself witnesses the failure of Martin's axiom at ℵ₁. The narrow support bounds
give a small splitting family and splitting columns in the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall Filling _root_.TopologyByExample.Forcing.SplittingColumns

/-- A one-step forcing recipe for the large tower profile with no Souslin tree. -/
theorem builds_filling_columns :
    CTM.Builds Ground.{u} fun N ↦
      (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ FillingMartinAxiomIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨f, hf, hff, hfill, hrec⟩ := exists_fills_of_chIn (gchIn_implies_chIn hg.1)
  have hfi := isFunction_of_isFunc hff
  let I := narrow M.carrier
  have hW : I.W = aleph1In M.carrier := rfl
  obtain ⟨raw, hr, hrf, hhit⟩ := listing_of_card I isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (narrow_names hg.powers.2)
  obtain ⟨book, hb, hbf, b⟩ := exists_testBook RelTest relTest_formula hW hf hr hrf
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  refine ⟨P, fun G hG ↦ ?_⟩
  have h := b.filterProperty hW narrow_long hf hfi hfill hrec hhit hG
  have hp := b.policy hW
  have hw := ccc_aleph1In_eq M P hp.ccc hG
  have c := ColumnsStage.of_policy hg.powers hp hhit hG (reflects_filling narrow_long hG)
    (pulls_filling_sigma hw.symm hfi (hw ▸ h.fills))
  have hcov := mt CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In c.tower
  exact ⟨hg.powers.strict hG c.splits.large,
    UniverseProfile.holds_largeTowerNumber c.tower hcov h.not_martin true
      (iff_of_true rfl h.noTree),
    fun h ↦ c.splits.large h.2, c.power, c.small, c.columns, c.reaping,
    fillingMartinAxiomIn_of_forcingPoset (subset_genericExtension P hG.one_mem hf)
      (hw.symm ▸ hff) h.fills h.filters⟩

/-- A model of the filling axiom with small splitting and large reaping. -/
theorem _root_.TopologyByExample.Forcing.Tall.exists_filling_columns :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ FillingMartinAxiomIn N.carrier :=
  (byRecipe builds_filling_columns).exists_model

end TopologyByExample.Forcing.Signed
