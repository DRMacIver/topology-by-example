/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.ScottTower
public import TopologyByExample.Theorems.CoverPairs
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.SparseTwin081
public import TopologyByExample.Theorems.StrategicCompactBounds
public import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# Menger covering questions for the Scott tower

The levels are relatively compact but the whole space is uncountable
and every compact subset is countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ScottTower

open FrontierMined TopologyByExample.ScottTower CoverGames

private theorem no_strategy : ¬ Wins .compact .fin .history Space := by
  have : CompactlyCoherentSpace Space := SatM.compactlyCoherentSpace_of_scott
  exact fun hk ↦ not_sigma_compact (StrategicBounds.sigma_of_kOne hk)

private theorem menger : Wins .point .fin .sequence Space :=
  (@markov_of_sigmaRelative _ _ sigma_relative).strategic.selection

/-- TBE-OP-11271. An ω-Menger Scott space need not be hemicompact. -/
theorem triple30 : RankedTriple0030 := by
  refine ⟨Space, inferInstance, ?_, @omega_of_sigmaRelative _ _ sigma_relative, inferInstance⟩
  intro hh
  exact not_sigma_compact (CompactTests.hemi_sigma (X := Space))

/-- TBE-OP-11280. A Menger Scott space need not admit a Markov k-Menger strategy. -/
theorem triple88 : RankedTriple0088 :=
  ⟨Space, inferInstance, fun hk ↦ no_strategy hk.strategic, menger, inferInstance⟩

/-- TBE-OP-11310. A Menger Scott space need not be σ-compact. -/
theorem triple222 : RankedTriple0222 :=
  ⟨Space, inferInstance, menger, inferInstance, not_sigma_compact⟩

/-- TBE-OP-11346. A Menger Scott space need not admit a winning k-Rothberger strategy. -/
theorem triple416 : RankedTriple0416 :=
  ⟨Space, inferInstance, menger, inferInstance, fun hk ↦ no_strategy hk.finite⟩

end TopologyByExample.OpenProblems.Resolved.ScottTower
