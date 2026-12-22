/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceFanRecursion
public import TopologyByExample.Spaces.TraceFanGame
public import TopologyByExample.Spaces.TraceFanObstruction
public import TopologyByExample.Theorems.CompactTraceStrategy

/-!
# A countable k-Rothberger fan under CH

The compact-finite subsets have no upper bound modulo finite for the
sequence of rows. Consequently the fan is not hemicompact, and every
enumeration has nonanalytic compact traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TraceFan

open CoverGames

/-- The fan obtained by the transfinite construction under CH. -/
abbrev Space (h : Cardinal.continuum.{0} = Cardinal.aleph 1) := Point (exists_good h).choose

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- Single selections from compact covers. -/
theorem kRothberger_of_ch : Wins .compact .one .sequence (Space h) :=
  kRothberger (exists_good h).choose_spec

/-- The compact-finite ideal of the fan is not a P-ideal. -/
theorem not_directed_of_ch : ¬ DirectedModFinite (compactFinite (Space h)) :=
  not_directed (exists_good h).choose_spec

/-- There is no countable cofinal family of compact subsets. -/
theorem not_hemicompact_of_ch : ¬ CompactTests.Hemicompact (Space h) :=
  not_hemicompact (exists_good h).choose_spec

/-- Even finite selections cannot be made by a winning strategy for compact covers. -/
theorem not_strategic_of_ch : ¬ Wins .compact .fin .history (Space h) :=
  fun hw ↦ not_hemicompact_of_ch h (hemicompact_of_countable_strategy hw)

/-- Every enumeration of the fan has a nonanalytic ideal of compact traces. -/
theorem not_analytic_of_ch {f : ℕ → Space h} (hf : Function.Surjective f) :
    ¬ MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f)) :=
  fun ha ↦ not_hemicompact_of_ch h
    ((compactTraces.analytic_iff_hemicompact (kRothberger_of_ch h).finite hf).mp ha)

end TopologyByExample.TraceFan
