/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.Sweep29CZeroDim

/-!
# TBE-OP-5690: the oscillatory punctiform graph is countable-dimensional

We prove `FrontierMined.PartialMatchOscillatoryPunctiformGraphHasCountableDimensional`.
The graph is the union of two zero-dimensional subspaces: the countable set of its points over
the rationals, and the set of its points over the irrationals. At an irrational the oscillating
function is continuous, so a slab of the graph between two nearby rational abscissae is a small
neighbourhood there, and it is clopen in the second subspace. A separable metric space that is the
union of two zero-dimensional subspaces has covering dimension at most `1`, and a
second-countable regular space of covering dimension at most `1` is countable-dimensional (here
the two pieces already exhibit it as a union of zero-dimensional subspaces). A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5690

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5690 holds: the oscillatory punctiform graph is countable-dimensional. -/
theorem proved : FrontierMined.PartialMatchOscillatoryPunctiformGraphHasCountableDimensional := by
  have := Sweep29CZeroDim.oscillatoryGraph_dimAtMostOne
  exact PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5690
