/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.LadderFan
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SigmaRelativelyCompact

/-!
# Three selection games questions under diamond

The ladder fan is regular, so its failure of σ-compactness excludes
σ-relative compactness and a Markov strategy in the Menger game.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LadderFan

open FrontierMined OrdinalCombinatorics TopologyByExample.LadderFan

private theorem no_relative (h : Diamond) : ¬ CoverGames.SigmaRelative (Space h) :=
  fun _ ↦ not_sigmaCompact (d := Classical.choice (exists_system h))
    SatE.regular_sigmaRelative_sigmaCompact

/-- TBE-OP-11304. A compactly coherent example with no Markov Menger strategy. -/
theorem triple192 (h : Diamond) : RankedTriple0192 :=
  ⟨Space h, inferInstance, inferInstance, fun hm ↦ no_relative h
    (CoverGames.sigmaRelative_of_markov hm), strategicRothberger⟩

/-- TBE-OP-11367. An example of countable tightness without σ-relative compactness. -/
theorem triple524 (h : Diamond) : RankedTriple0524 :=
  ⟨Space h, inferInstance, CompactHausdorff.sequential_countablyTight, no_relative h,
    strategicRothberger⟩

/-- TBE-OP-11450. A sequential example without σ-compactness. -/
theorem triple783 (h : Diamond) : RankedTriple0783 :=
  ⟨Space h, inferInstance, inferInstance, not_sigmaCompact, strategicRothberger⟩

end TopologyByExample.OpenProblems.Resolved.LadderFan
