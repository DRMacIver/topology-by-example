---
name: 'Testing collectionwise Hausdorff reflection on Moore spaces'
kind: general
concerns:
  properties: [first-countable, t2, collectionwise-hausdorff, moore-space]
status: lean
lean: TopologyByExample.MooreGraphs.mooreFailure_iff
---
## Statement

For an infinite cardinal $\kappa$, let $R(\kappa)$ be the
following reflection principle.

> A first countable Hausdorff space is collectionwise Hausdorff
> if every closed discrete subset of size at most $\kappa$
> has a [disjoint expansion](../families/moore-graphs/results/expansions.md).

There exists a Moore space which is not collectionwise Hausdorff
but has disjoint expansions for all its closed discrete subsets
of size at most $\kappa$ if and only if $R(\kappa)$ fails.

## Proof

*Sufficiency.* From a space witnessing failure of $R(\kappa)$,
[obtain a graph](moore-graph-reflection-transfer.md) with
the same separation properties. Its space is a
[Moore space](../families/moore-graphs/values/moore-space.md).

*Necessity.* A Moore space is regular and $T_1$, hence Hausdorff.
A development supplies a countable local basis at every point.
Thus the given Moore space witnesses failure of $R(\kappa)$. $\blacksquare$
