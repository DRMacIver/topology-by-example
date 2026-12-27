/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphProfiles
public import TopologyByExample.Spaces.MooreGraphRank
public import TopologyByExample.Spaces.MooreGraphBranchProfile
public import TopologyByExample.Spaces.MooreGraphEquivalence
public import TopologyByExample.Spaces.MooreGraphSquareProfile
public import TopologyByExample.Spaces.MooreGraphStationaryProfile
public import TopologyByExample.Spaces.MooreGraphInjection
public import TopologyByExample.Spaces.MooreGraphSums

/-!
# Graph spaces from sums, coherent functions, branches and walks

The examples include a split graph with stationary separation, a
graph recording the tips of a branch space, and a graph whose
separated vertex sets are exactly those of size at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Cardinal SetTheory SquareSequence DowkerAlephTwo

theorem Coherent.sides : Coherent.graph.split.InseparableSides :=
  Coherent.crossings.split_sides le_rfl aleph0_lt_mk

theorem Branches.pairs (h : MartinsAxiomKappa ℵ₁) : Branches.exampleGraph.AllPairs :=
  Branches.exampleGraph.normal_iff.mp (Branches.normal_of_ma h)

namespace Walks

/-- The graph of a chosen sequence, given the closure-free square principle. -/
def chosen (h : SquareOmegaOne) : Data Omega2 := graph h.choose_spec

theorem cardinality : #Omega2 = Cardinal.aleph 2 :=
  mk_omega2.trans aleph_two_eq_succ_aleph_one.symm

theorem high (h : SquareOmegaOne) : (chosen h).Crossings ℵ₁ :=
  crossings h.choose_spec

theorem sides (h : SquareOmegaOne) : (chosen h).InseparableSides :=
  (high h).sides aleph0_lt_aleph_one.le large

theorem small (h : SquareOmegaOne) : (chosen h).IsolatesUpTo ℵ₁ :=
  fun _ ↦ isolates h.choose_spec

end Walks

end TopologyByExample.MooreGraphs
