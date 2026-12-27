/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.TallBase
import TopologyByExample.Forcing.Universe.QSet

/-!
# Common output of two narrow iterations

Retain the bound on tests as well as the cardinals. It is this bound
that gives splitting columns after the last tree step. That step is
strict because it removes the uncountable Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel Tall _root_.TopologyByExample.Forcing.SplittingColumns

/-- The inputs required by the final tree step in both constructions. -/
structure ColumnsStage (N : CTM.{u}) : Prop where
  tower : ¬ TowerNumberEqAleph1In N.carrier
  continuum : ContinuumEqAleph3In N.carrier
  power : PowerAleph2LeContinuumIn N.carrier
  splits : SplitsSmall N.carrier
  small : SplittingNumberLeAleph2In N.carrier
  tests : BoundedTestsIn N.carrier (aleph2In N.carrier)

theorem ColumnsStage.strict {M : CTM.{u}} (h : ColumnsStage M)
    {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (hq : ¬ ExistsQSetIn (M.extend _ hg).carrier) :
    M.carrier ⊂ (M.extend P hg).carrier :=
  strict_change hg (fun N ↦ ¬ ExistsQSetIn N.carrier)
    (fun hn ↦ hn (existsQSetIn_of_not_towerNumberEqAleph1In h.tower)) hq

end TopologyByExample.Forcing.Signed
