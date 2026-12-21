/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Equivalent formulations of two questions on curves

Rogers's question about arcs and Grace's question about monotonely refinable maps
each occur twice with different ways of presenting the hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CurveQuestionEquivalences

/-- The six hypotheses in Pearl's F19 define precisely a Type 2 curve. -/
theorem rogers :
    Opit1GeneralContinuaAlgCp.RogersTypeTwoCurveContainsArc ↔
      PearlTopologyProceedings1.PearlF19TypeTwoHomogeneousCurveContainsArc := by
  constructor
  · exact fun h X _ a b c d e f => h X ⟨a, b, c, d, e, f⟩
  · rintro h X _ ⟨a, b, c, d, e, f⟩
    exact h X a b c d e f

/-- The refinements in Pearl's G8 and Grace's formulation differ only in the
order of the arguments to the distance function. -/
theorem grace :
    PearlTopologyProceedings1.PearlG08MonotonelyRefinableMapRegularCurves ↔
      HoustonAndNadlerContinua.GraceMonotonelyRefinableMapBetweenDistinctRegularCurves := by
  constructor
  · rintro ⟨X, Y, i, j, f, hX, hY, hn, hc, hs, hr⟩
    refine ⟨X, Y, i, j, f, hX, hY, ⟨hc, hs, ?_⟩, ⟨fun e => hn ⟨e⟩⟩⟩
    intro ε hε
    obtain ⟨g, hm, hd, hf⟩ := hr ε hε
    exact ⟨g, hm, fun x => (dist_comm _ _).trans_lt (hd x), hf⟩
  · rintro ⟨X, Y, i, j, f, hX, hY, ⟨hc, hs, hr⟩, hn⟩
    refine ⟨X, Y, i, j, f, hX, hY, fun ⟨e⟩ => hn.false e, hc, hs, ?_⟩
    intro ε hε
    obtain ⟨g, hm, hd, hf⟩ := hr ε hε
    exact ⟨g, hm, fun x => (dist_comm _ _).trans_lt (hd x), hf⟩

end TopologyByExample.OpenProblems.Resolved.CurveQuestionEquivalences
