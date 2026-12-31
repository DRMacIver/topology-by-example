/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallNsv
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallStage
import TopologyByExample.Forcing.NSVTower.Extension

/-!
# The narrow Martin iteration over two grounds

Use the same iteration directly, or following the two-step NSV recipe.
The first variant takes one step and the second takes three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall _root_.TopologyByExample.Forcing.SplittingColumns

/-- The narrow Martin iteration with the preservation clause retained. -/
theorem martin_step (M : CTM.{u}) (hp : TallPowers M) :
    M.Next fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧
      (ExistsSigmaCentredNSVTowerIn M.carrier → ExistsSigmaCentredNSVTowerIn N.carrier) := by
  let I := narrow M.carrier
  obtain ⟨book, hb, hbf, raw, h, hhit⟩ := exists_narrow M hp.2
  let P := I.poset book hb hbf I.L (ZFSet.mem_insert _ _)
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨hma, ht, hc, hpow, hs⟩ := narrow_values hp.2 h hhit hG
  have c := ColumnsStage.of_values hp h.policy.all_ccc hG ht hc hpow hs
  exact ⟨hp.strict hG hs.large, UniverseProfile.holds_martinAxiom hma, fun h ↦ hs.large h.2, hpow,
    c.small, c.columns, c.reaping,
    fun hn ↦ hn.extend M P h.ccc hG⟩

theorem builds_martin_columns :
    CTM.Builds Ground.{u} fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  obtain ⟨P, hP⟩ := martin_step M hg.powers
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨h, hm, hc, hp, hs, hv, hr, -⟩ := hP G hG
  exact ⟨h, hm, hc, hp, hs, hv, hr⟩

theorem builds_martin_columns_nsv :
    CTM.Builds Ground.{u} fun N ↦ UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier := by
  refine builds_nsv.step fun M hg ↦ ?_
  obtain ⟨P, hP⟩ := martin_step M hg.1
  refine ⟨P, fun G hG ↦ ?_⟩
  obtain ⟨h, hm, hc, hp, hs, hv, hr, hn⟩ := hP G hG
  exact ⟨h, hm, hc, hp, hs, hv, hr, hn hg.2.2⟩

/-- Martin's axiom and splitting columns with a small splitting family. -/
theorem _root_.TopologyByExample.Forcing.Tall.exists_martin_columns :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier :=
  (byRecipe builds_martin_columns).exists_model

/-- The same conclusions together with a σ-centred NSV tower. -/
theorem _root_.TopologyByExample.Forcing.Tall.exists_martin_columns_nsv :
    ∃ N : CTM.{u}, UniverseProfile.martinAxiom.Holds N.carrier ∧
      ¬ ContinuumEqAleph2In N.carrier ∧ PowerAleph2LeContinuumIn N.carrier ∧
      SplittingNumberLeAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      ReapingNumberEqContinuumIn N.carrier ∧ ExistsSigmaCentredNSVTowerIn N.carrier :=
  (byRecipe builds_martin_columns_nsv).exists_model

end TopologyByExample.Forcing.Signed
