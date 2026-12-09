/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1292.Space

/-!
# TBE-OP-1292: a countable regular Fréchet–Urysohn space of uncountable `π`-weight

Juhász asked (Hrušák, Almost disjoint families and topology, in Recent Progress in General
Topology III, Problem 10.10) whether there is, in ZFC, a countable Fréchet–Urysohn space of
uncountable `π`-weight. Dow answered yes: A. Dow, `π`-weight and the Fréchet–Urysohn property,
Topology Appl. 174 (2014) 56–61, Theorem 3.5, builds in ZFC a countable regular Fréchet–Urysohn
topology on the finite sequences of naturals with `π`-weight at least `𝔟`. A preprint version of
the paper was read in full; the published version was not read.

We formalize Dow's construction (files `Tree`, `Scale`, `Convergence`, `Space` of this
directory) over the library's bounding scale of length `𝔟`, proving only that the `π`-weight is
uncountable (not that it is at least `𝔟`). The construction is uniform in ZFC; there is no case
split. Departures from the paper, all the agents' own: the sets `U_α` are given by an explicit
formula instead of the recursion of Dow's Lemma 3.1, the proof of Lemma 3.4 is reorganised, and
regularity (stated in Dow's abstract, not spelled out in the preprint) is proved from the fact
that every subbasic set is clopen.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

open TopologyByExample.CardinalCharacteristics

/-- Juhász's question (Recent Progress III, Problem 10.10) has a positive answer in ZFC:
Dow's space over a scale of length `𝔟` is countable, regular, `T₁`, Fréchet–Urysohn and has
uncountable `π`-weight. -/
theorem proved : RecentProgress3Part2.JuhaszZfcCountableFrechetUncountablePiWeight :=
  ⟨DowSpace boundingDowScale, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, aleph0_lt_topPiWeight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1292
