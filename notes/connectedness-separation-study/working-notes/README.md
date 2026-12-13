# Conjecture 5 working notes

**Research paused.** The [consolidation and restart point](two-core-consolidation.md)
separates the verified removal and graph results from the informal
reductions. The Polish existence question remains unresolved.

For the finite-dimensionality question under countable dense homogeneity,
see the [CDH research handoff](../cdh-dimension/README.md).

For the two-core question see the [equivalence to unrestricted
Polish existence](two-core-equivalence.md), the
[countable graph refinement](two-core-countable-graph.md) and the
[extension to any finite number of cores](two-core-swaps.md).
The [infinite removal theorem](two-core-infinite-removal.md) strengthens
the [cofinite trace obstruction](two-core-cofinite.md). Every infinite set
has an infinite subset whose deletion leaves a Polish candidate.
The [weighted version](two-core-weighted-removal.md) handles $F_\sigma$
P-ideals, including the case of a different surviving subcandidate
for each small deletion.
See also the [working synthesis](two-core-synthesis.md),
including the colouring audit, the [shift construction](two-core-shift.md),
its [extension to Polish carriers](two-core-carrier-shift.md) and
the [marked-pair argument](two-core-marked-pairs.md). The
[graph refinement](two-core-discrete-graph.md) makes both closed countable
cores discrete while preserving every connected subset. This extends
to [scattered sets](two-core-scattered.md) and applies to the
[single real function construction](two-core-single-height.md).
The [scattered descent](two-core-scattered-descent.md) covers any
uncountable family of disjoint countable dispersion sets.

The [research account](research-account.md) is the entry point: results,
examples, unsuccessful constructions, corrected arguments, and remaining
questions. The broader conjecture has a CH counterexample. The existence
of a separable counterexample remains unresolved in this investigation.

The [two-core separator argument](two-core-separators.md) gives an informal
splitting result for the remaining Polish question. The
[restoration argument](two-core-restoration.md) applies it to both cores.
The [diagonal argument](two-core-diagonal.md) excludes exact ultrafilter
restoration, leaving a co-countable candidate with infinitely many
pairwise disjoint separators inside each inherited core. The
[trace argument](two-core-traces.md) colours the cores simultaneously
and gives open exhaustions on both sides of a cut missing a colour.
The [local refinement argument](two-core-local.md) gives disjoint closures
inside prescribed disjoint clopens after at most one deletion per core.
It reduces the simultaneous separator conclusion to at most two deletions.
The [opposite-core argument](two-core-crosses.md) gives either disjoint
refinements across the two complements or a closed candidate covered
by two totally disconnected sets whose clopen pieces always meet.
The [two-core descent](two-core-descent.md) applies in both cases and
produces a subcandidate covered by countably many closed totally
disconnected sets meeting pairwise in one inherited core.
The [quasicomponent argument](two-core-kernel.md) distinguishes a
simultaneous clopen partition from a quasicomponent meeting every
Polish subcandidate uncountably. It also controls the intersections
of countable cuts through a common perfect set.
The [global diagonal](two-core-global.md) gives countably many witnesses
for all such cuts at once and for their pairwise intersections.
The [countable rank argument](two-core-rank.md) iterates this on
closed subsets and obtains one choice of core across the stages
of a candidate of least rank.
The [avoidance argument](two-core-avoidance.md) identifies the pairs
that can be separated while avoiding any prescribed countable set.
It gives disjoint countable deletions with the same quasicomponent
relation on surviving points and disjoint stage closures covering
the whole space for cuts outside one countable set.
The [real-function argument](two-core-levels.md) turns more than
$\aleph_1$ disjoint cuts between fixed points into a continuous
function separating them with countable fibres outside countably
many levels. It arranges countably many such functions to vary on
pairwise disjoint closed sets avoiding the original cores.
The [component intersection argument](two-core-intersection.md) gives
a common closed set in a single real-function class if no subcandidate
admits a further disjoint closed core. It localizes the countable
deletions so they can accumulate only on that set.
The [transversal tests](two-core-transversals.md) remove the finite
maximum assumption. They distinguish uncountably many disjoint
closed cores, uncountably many disjoint countable dispersion sets
without such a closed family, and countable sets protecting
subcandidates against all countable deletions outside them.
The [finite bound argument](two-core-finite-packing.md) forces a
free ultrafilter on one dispersion set if the number of disjoint
countable dispersion sets is bounded across subcandidates. It rules
out a P-point and describes the choices on the other sets.
Under the same bound the [compact separator argument](two-core-compact-pruning.md)
preserves connectedness under countable compact deletions even on
subspaces where the deleted trace need not be compact.
The [trace orders](two-core-orders.md) put fixed linear orders on
the two cores. Every nondegenerate connected subset contains a copy
of the rational order on at least one of its two traces.
The [successive refinement argument](two-core-both-orders.md) obtains
this on both cores after at most two punctures, even for the trace
of the closure of each nonempty clopen of the punctured connected set.
The [common boundary test](two-core-boundary-orders.md) either gives
one labelling with uncountable image closure for every separator in
a chosen core or forces an uncountable family of open sets whose
closures have totally disconnected finite unions.
The [converging cuts argument](two-core-convergent-cuts.md) extends
this to selected countable unions and gives a single colouring of
part of the opposite core testing visits to all sufficiently late cuts.
The [uniform colouring argument](two-core-uniform-colours.md) iterates
on closed remainders. It gives a single separator test on a subcandidate
or partitions any opposite countable dispersion set into infinitely
many dispersion sets after at most one common puncture.
The [two-cover grid](two-core-grid.md) combines both colourings
when the separator alternative fails. Choosing one row colour
independently in each column gives a dispersion set missing both cores.
The [dispersion point argument](two-core-persistent-point.md)
refines the separator test to preserve candidacy or identifies
a puncture with arbitrarily thin closed dispersion sets.
The [dense subspace argument](two-core-dense-point.md) gives a
separator test on every countable set avoiding a dispersion point
of a dense connected subspace and proves uniqueness in the exceptional case.
The [two-centre argument](two-core-centres.md) shows that in the
grid case at most two points can disperse any nondegenerate connected
subset, counting all such subsets together.
After these punctures the [compact deletion argument](two-core-compact-traces.md)
preserves connectedness on every nondegenerate connected subset after
deleting any countable compact subset of the original space.
The [affine cut obstruction](two-core-affine.md) rules out bounded
finite endpoint words and some unbounded ones in a proposed
infinite-subspace construction for the two-piece case.
The [order argument](two-core-order.md) gives a singleton cut for
the transition example that evades those tests and treats arbitrary
rules based on the two heights and the order of alternating runs
when ties give zero.

The [attempted two-core construction](two-core-colouring.md) fails for
every choice of its tests. Its last section gives a disconnecting
colouring using the same diagonal argument.

The [formal proof index](formal-proof-index.md) identifies the completed
Lean proofs and distinguishes them from arguments retained only in prose.
The [archive index](archive-index.md) gives the contents of 36 intermediate
notebooks. Those notebooks are historical records: their proposals and
status claims must be read alongside the later account and corrections.

Published mathematical pages are under `content/`. This directory and the
auxiliary proofs under `TopologyByExample/Wip/` are excluded from the main
site. The proof collection has a separate build target:

```sh
cd lean
lake build --wfail TopologyByExample.Wip.Conjecture5Research
```

The [publication plan](../publication/plan.md) records integration and
validation of the examples and the countable-dispersion theorem.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
