/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.Factor
public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.Product
public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.Staircase

/-!
# TBE-OP-3369: small-displacement fixed-point-free maps on a tree-like continuum

Bellamy asked whether every tree-like continuum `X` admits `ε > 0` such that every self-map of
`X` moving each point less than `ε` has a fixed point. The answer is no: P. Minc, *A tree-like
continuum admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46
(1992), 99-106, Theorem 4.2, constructs a tree-like continuum with, for every `ε > 0`, a
fixed-point-free self-map whose trajectories all have diameter less than `ε`; the paper presents
this as the answer to Bellamy's question, Problem 28 of W. Lewis's list of continuum theory
problems (Topology Proc. 8 (1983)).

The proof here follows the space and maps of the proof of Minc's Theorem 4.2: a closed subset of a
countable power of a factor space, with maps that act by a fixed-point-free map in one coordinate,
keep the earlier coordinates and send the later ones to a point of an invariant set
(`not_lewis28_of_fpf_of_stair`). It departs from the paper in two ways. The factor space is the
continuum formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518, whose key ingredients are the
agents' own, in place of the paper's variants of Bellamy's continuum. The proof that the space is
tree-like is the agents' own (maps onto finite staircases of trees glued at single points,
`hasTreeCovers_stair`, `hasTreeCovers_union`), in place of the paper's Proposition 4.1, whose proof
rests on results of Case-Chamberlin and Sher that were not obtained. D. P. Bellamy's 1980 paper
was not obtained. The proof has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3369

open TopologyByExample.TreeLike.SmallDisplacement TopologyByExample.TreeLike.PeriodicPointFree
  TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- TBE-OP-3369: some tree-like metric continuum has, for every `ε > 0`, a fixed-point-free
continuous self-map moving every point by less than `ε`. -/
theorem disproved :
    ¬ Lewis28BellamyTreeLikeSmallDisplacementFpp :=
  not_lewis28_of_fpf_of_stair fm fm_ne isClosed_Zm mapsTo_fm_Zm ζm_mem σX σX_surjective σX_mono
    σX_sep fun m ↦ hasTreeCovers_stair (tmT_hasTreeCovers m) (finite_image_σX_Zm m) _ m

end TopologyByExample.OpenProblems.Solutions.TbeOp3369
