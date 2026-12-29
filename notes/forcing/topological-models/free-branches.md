# Free sets for the old relations

There is a [joint model](../../../lean/TopologyByExample/Forcing/FreeBranches/Result.lean)
of $K,L,X$. In it
$\mathfrak s=\mathfrak b=\operatorname{cov}(\mathcal M)=\mathfrak c=\aleph_2$
and $2^{\aleph_1}>\mathfrak c$. There is no Souslin tree. In particular,
even with this strict inequality it is consistent that a compact
Hausdorff space is perfectly normal exactly when it is hereditarily
separable. Indeed, $K$ gives one direction. A perfectly normal compact
Hausdorff space has countable spread, so the
[countable spread characterization of $L$](conditional.md#separability-and-countable-spread)
gives the other.

The proof of $L$ uses the [free or bounded principle](../../../lean/TopologyByExample/Forcing/HereditaryRows/Principle.lean).
Write $W=\omega_1$ and consider a relation $S$ on $W$, keeping only
pairs in increasing order. Call a set free if no two of its members are
related, and bounded if for every finite subset there is a common strict
upper bound in $S$. The principle asks for an uncountable free or bounded
set. It [suffices](../../../lean/TopologyByExample/Forcing/HereditaryRows/FreeReduction.lean)
to consider thin relations. These have only countable bounded sets,
and arbitrarily large ordinals avoid the successors of any prescribed
finite set.

## One preparation for many relations

Under CH there can still be more than $\aleph_2$ thin relations.
We use a [countably closed preparation](../../../lean/TopologyByExample/Forcing/FreeBranches/Unions.lean)
to deal with all the old ones at once. This implements the branch idea
of [the earlier argument](../universe-principles/perfect-normality-20.md)
directly at a stage of a countable support iteration. We can work
with relations already in the intermediate model.

The [tag](../../../lean/TopologyByExample/Forcing/FreeBranches/Tags.lean)
at rank $\alpha$ for $S$ records $\alpha$, its $S$-predecessors, and
all finite subsets of $\alpha+1$ with a common strict upper bound in
$S$. The bound may be arbitrarily far above $\alpha$. The tags are
hereditarily countable. An index for $S$ is a set of such tags, at
least one at each rank.

A [condition](../../../lean/TopologyByExample/Forcing/FreeBranches/Order.lean)
assigns labels in $W$ to countably many tags on specified indices.
On each index the labels strictly increase with the ranks, and each
rank occurs at most once. Indices sharing a label agree on its tag
and on the entire labelled past below it. An extension keeps all old
records. On each index, all records up to any of the old labels must
come from one old index, the same one throughout this initial segment.
An index already in use must copy itself. Above the old labels one can
[append a fresh tag](../../../lean/TopologyByExample/Forcing/FreeBranches/Extend.lean)
of sufficiently high rank on any index.

A directed union still respects this extension rule. For a new index,
its first appearance in any extension of the given condition fixes how
its old segment can be copied. To get
[paired master conditions](../../../lean/TopologyByExample/Forcing/FreeBranches/Pic.lean),
take a countable directed family in the first elementary submodel
meeting its dense sets, and its isomorphic image in the second. The
isomorphism fixes tags and labels. An index mapped back into the first
model must be fixed, since the two sets of tags agree there and the
model sees any difference between them. Thus the two unions agree on
shared indices. Taking both together merely duplicates branches.

## Chains of labels

Suppose an unbounded set of labels has each pair on a common branch.
[One branch carries them all](../../../lean/TopologyByExample/Forcing/FreeBranches/Capture.lean).
Otherwise any index in use can be challenged by exhibiting a label of
the set which occurs elsewhere and is missing at that index. Once the
index and the label occur, the absence is permanent.

Take a condition in the generic filter with at least one record. By
the forcing theorem it can be strengthened in the filter so that,
below the new condition, such a challenge can always be met for any
index in use. Indeed a condition in the filter forcing failure at a
particular index would contradict the assumed absence of a covering
branch. In the ground model, successively handle the countably many
indices of a condition. Repeat this for the indices introduced in the
process. The [union](../../../lean/TopologyByExample/Forcing/FreeBranches/Fusion.lean)
after countably many rounds witnesses failure for every index in use
there. This is dense, so take such a condition in the filter.

Pick a label in the set above all labels of this condition. Its branch
must carry all the earlier labels from the set, by pairwise agreement.
The old part is copied from a single index of the condition. That
index is in use since there is at least one witnessed label. Its own
missing label gives a contradiction.

## The common relation

Put an edge between labels if the corresponding ranks are related
on some branch. Every branch through the upper label then
[sees this edge](../../../lean/TopologyByExample/Forcing/FreeBranches/Relation.lean).
In particular, labels with a common upper bound occur on one branch.
An uncountable bounded set would therefore be carried by one index.
Take a finite subset and a branch witnessing a common upper bound.
This branch and the chosen index agree through the largest label of
the finite set. Its tag [transfers the upper-bound test](../../../lean/TopologyByExample/Forcing/FreeBranches/Preimage.lean).
So the original relation would have an uncountable bounded set.
Countable closure [prevents this](../../../lean/TopologyByExample/Forcing/FreeBranches/Preserve.lean):
if a condition forced such a set, a descending recursion of length
$\omega_1$ deciding arbitrarily high members would already give one
in the ground model.

For a finite set of forbidden labels, the corresponding ranks on a
fixed branch form a finite set in the ground model. Arbitrarily high
tags on that branch avoid all their successors. Adding such a tag
with a fresh high label is dense. Thus the [common relation is thin](../../../lean/TopologyByExample/Forcing/FreeBranches/Common.lean)
and the partial maps from ranks to labels have the following extra
property. Above any cutoff, each has a value avoiding the successors
of the forbidden labels, with preimage also above the cutoff.

## Free sets and the iteration

Now force with a finite free set and finitely many bounded sets as
promises. New points must avoid the promises. Since the promises
have countable union, the extra property lets us put arbitrarily high
points from any chosen branch into the free set. Its preimage on each
branch is therefore uncountable and free for the old relation.
The [second forcing](../../../lean/TopologyByExample/Forcing/FreeBranches/Successor.lean)
has the countable chain condition and, by CH, has a copy on $W$.
The [combined forcing](../../../lean/TopologyByExample/Forcing/FreeBranches/Step.lean)
satisfies the proper isomorphism condition.

Start with CH and $2^{\aleph_1}>\aleph_2$. In the
[iteration of length $\omega_2$](../../../lean/TopologyByExample/Forcing/FreeBranches/Iteration.lean)
use these combined forcings cofinally often, interleaved with Cohen
and Mathias reals. CH holds at all proper stages, and the strict
power inequality survives to the end. Every thin relation in the final
model [appears at an earlier stage](../../../lean/TopologyByExample/Forcing/FreeBranches/Final.lean)
where it is already thin, so it gets an uncountable free set.

At limit stages the [joint iterand](../../../lean/TopologyByExample/Forcing/ThinSets/Joint/Iteration.lean)
supplies the four principles $FP,SQ,TI,PP$. The
[implications](../universe-theorems.yaml) give $A$ from $FP,SQ$,
then $K$ from $A,TI$ and the large bounding number. The point family
principle gives $N$. Thus $A,B,J,K,L,N$ hold in a single model.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
