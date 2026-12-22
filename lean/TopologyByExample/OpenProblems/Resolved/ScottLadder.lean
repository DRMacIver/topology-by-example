/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.ScottLadder
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.SparseTwin081
public import TopologyByExample.Theorems.StrategicCompactBounds
public import TopologyByExample.Theorems.UltranormalAndRealcompact

/-!
# Six covering questions for Scott spaces under diamond

The Scott space of the ladder system admits single selections for ω-covers,
but every compact family has bounded union. The failures below follow from
the absence of a countable compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ScottLadder

open FrontierMined OrdinalCombinatorics TopologyByExample.ScottLadder CoverGames

private theorem no_strategy (h : Diamond) : ¬ Wins .compact .fin .history (Space h) := by
  have : CompactlyCoherentSpace (Space h) := SatM.compactlyCoherentSpace_of_scott
  exact fun hk ↦ not_sigmaCompact (StrategicBounds.sigma_of_kOne hk)

/-- TBE-OP-11271. The ω-Menger property need not give hemicompactness. -/
theorem triple30 (h : Diamond) : RankedTriple0030 := by
  refine ⟨Space h, inferInstance, ?_, omegaRothberger.finite, inferInstance⟩
  intro hh
  exact not_sigmaCompact (CompactTests.hemi_sigma (X := Space h))

/-- TBE-OP-11280. Menger need not give a Markov k-Menger strategy. -/
theorem triple88 (h : Diamond) : RankedTriple0088 :=
  ⟨Space h, inferInstance, fun hk ↦ no_strategy h hk.strategic, rothberger.finite, inferInstance⟩

/-- TBE-OP-11290. Rothberger need not give a countable compact testing sequence. -/
theorem triple146 (h : Diamond) : RankedTriple0146 :=
  ⟨Space h, inferInstance, fun hk ↦ not_sigmaCompact (SatV3.sigmaCompactSpace_of_kOmega hk),
    rothberger, inferInstance⟩

/-- TBE-OP-11294. Single selections for ω-covers need not give a Markov Rothberger strategy. -/
theorem triple162 (h : Diamond) : RankedTriple0162 :=
  ⟨Space h, inferInstance, fun hm ↦ not_sigmaCompact (sigmaCompact_of_markovRothberger hm),
    omegaRothberger, inferInstance⟩

/-- TBE-OP-11310. A Menger Scott space need not be σ-compact. -/
theorem triple222 (h : Diamond) : RankedTriple0222 :=
  ⟨Space h, inferInstance, rothberger.finite, inferInstance, not_sigmaCompact⟩

/-- TBE-OP-11346. Menger need not give a winning k-Rothberger strategy. -/
theorem triple416 (h : Diamond) : RankedTriple0416 :=
  ⟨Space h, inferInstance, rothberger.finite, inferInstance, fun hk ↦ no_strategy h hk.finite⟩

end TopologyByExample.OpenProblems.Resolved.ScottLadder
