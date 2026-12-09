/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Main

/-!
# TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point

We disprove `PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint`, the second
part of Edwards's question in W. Lewis's list of continuum theory problems (Problem 35): does
every self-homeomorphism of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

The homeomorphism is the shift of the natural extension of `fm` restricted to the intersection of
the ranges of its iterates, a tree-like continuum on which `fm` is surjective
(`TreeLike.PeriodicPointFree.not_all_three_of_ppf`,
`TreeLike.PeriodicPoint.not_all_three_of_surjective_ppf`); Minc's 1996 paper uses the same shift
device, which it credits to J. B. Fugate and L. Mohler.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2518

open TopologyByExample.OpenProblems

/-- **TBE-OP-2518** fails: some self-homeomorphism of a tree-like continuum has no periodic
point. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  TreeLike.PeriodicPointFree.not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp2518
