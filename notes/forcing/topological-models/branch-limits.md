# Refined splitting without Souslin trees

[TreeRows](../../../lean/TopologyByExample/Forcing/EfimovSpace/TreeRows.lean)
proves `EfimovSpace.exists_ctm_refinedSplitting_noTree_of_splitting` for
both values of the splitting number. With argument `false` it gives 1S,
`realised_all_large_noTree`. With `true` it gives 5S,
`realised_hechler_noTree`. In each case the exact profile, continuum
$\aleph_2$ and refined splitting hold in the same model. The implications
RS ⇒ TS ⇒ ¬B supply the negative witness for B in 1S.

The branch argument uses three ingredients.

* [Recover](../../../lean/TopologyByExample/Forcing/IndependentSplitting/Recover.lean)
  recovers traces in the old model.
* [BranchLift](../../../lean/TopologyByExample/Forcing/EfimovSpace/BranchLift.lean)
  and [Old](../../../lean/TopologyByExample/Forcing/EfimovSpace/Old.lean)
  transport the data to the lifted book.
* [Positive](../../../lean/TopologyByExample/Forcing/ColumnCover/Positive.lean)
  and [Transfer](../../../lean/TopologyByExample/Forcing/EfimovSpace/Transfer.lean)
  handle the old ultrafilter and side conditions.

The 1QS model is already proved as
`EfimovSpace.exists_ctm_refinedSplitting_avoiding false true`.

## Moving the branch before the iteration

Over GCH and diamond fix a coherent Souslin tree S. Run the paired book
from EfimovSpace.PairedBook with `SomeSet AdmitsSort` in the optional slots,
using S as parameter. All the other stages are σ-centred, so the product
test of HechlerSouslin.Stages preserves S. Just as in EfimovSpace.TreeRows,
adding a branch at the end disposes of Q-sets, and the filters at the
admissible slots rule out remaining Souslin trees. Compute cardinal
invariants in this order. For refined splitting commute the branch to
the beginning using Book.IsLift. The old Cohen, sorted and avoiding
arguments remain valid. It remains to handle the Laver–Prikry step.

Write K for a model immediately before a limit Cohen step, N immediately
after it and before the following Laver-Prikry step, and b for the branch
through S. The Laver-Prikry order uses an ultrafilter base U in N.
By Tower.dual_souslinTree the order does not change in N[b]. A branch s
in K[b] need not be in K, so a direct appeal to IsStageBase fails.
However, the first stage of each countable initial segment is unchanged
by commuting S past each stage, by Book.IsLift.initial_iff. In particular
the node data computed along s are unchanged, by Book.IsLift.dataSet_eq.

For ColumnCover.positive_dual_of consider a sequence Y of generated
traces on s in N[b] with no positive column. Bound the countably many
seeds by θ. At β ≥ θ each trace has a least earlier member according to
the β numbering. Its bit at β equals the exclusive or of s(β) and a
known node bit. Two possible extensions of s restricted to θ and Y below
θ which first differ at β have complementary decisions at β for every
row. But in each extension a U-large set of rows omits β. Their
intersection is nonempty, a contradiction. The bounded restrictions
of s and Y are all old since S adds no reals. Taking the union of the
old approximations therefore reconstructs both s and Y in N. This is
`IndependentSplitting.mem_of_generated_misses`. Moreover s lies in K
since all its countable initial segments belong to K and the Cohen
step adds no new branches through old trees. The actual older
ultrafilter hypothesis now applies. The interface combining the facts
up to this point is `IndependentSplitting.IsStageBase.recover`.
The argument does not require any strengthening of diamond, of the
choice of the ultrafilter, or of the trace preservation hypotheses.

## How the two constructions fit together

[PairStage](../../../lean/TopologyByExample/Forcing/EfimovSpace/PairStage.lean)
separates the ultrafilter hypothesis from the positive-column condition.
`IsUltraBase.preservesGenerated` uses the ultrafilter in the smaller model,
together with the copy of the dual order and the positive-column condition
in the stage model. `LimitPairs.preservesGenerated` applies this with both
models equal.

[PairLift](../../../lean/TopologyByExample/Forcing/EfimovSpace/PairLift.lean)
proves `LimitPairs.preservesGenerated_lift` with the original stage as
the smaller model. The lifted stage is obtained by adding the branch to
the original one. The two stages have the same first uncountable ordinal.
Every club in the larger model contains a club in the smaller one by the
countable chain condition. This gives the stationarity hypothesis for
`positive_dual_of`, and the recovery argument above supplies the remaining
hypothesis.

[SortedLift](../../../lean/TopologyByExample/Forcing/EfimovSpace/SortedLift.lean)
handles both choices of the iteration. For small splitting the sorted
iteration preserves a ground splitting family. For large splitting the
paired iteration uses the extra Laver–Prikry stages after limits. The
lifted iterations have the same classification into sorting and centred
orders. In both cases `TreeSteps.refinedSplittingIn` obtains the branch
covers after lifting. The proof of the cardinal invariants and the
elimination of Souslin trees uses the original order of forcing.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
