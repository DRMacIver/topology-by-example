---
name: Countably compact subsets of pseudoradial spaces with unique sequential limits
kind: general
concerns: {properties: [pseudoradial, unique-sequential-limits, countably-compact, sequentially-compact]}
status: lean
lean: TopologyByExample.CompactGDelta.seqCompact_of_pseudoradial
---
## Statement

In a [pseudoradial](../properties/pseudoradial.md) space $X$ with
[unique sequential limits](../properties/unique-sequential-limits.md),
each [countably compact](../properties/countably-compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence in a countably compact subset $A$. It has a
cluster point in $A$. Applying the [subsequence lemma](pseudoradial-cluster-subsequence.md)
to the open set $X$ gives a subsequence converging to some $y\in X$.

This subsequence too has a cluster point in $A$. If $y\notin A$,
the open set $X\setminus\{y\}$ contains this cluster point, since
$X$ is [$T_1$](unique-sequential-limits-implies-t1.md). A second
application of the lemma gives a further subsequence converging to
a point different from $y$, contradicting uniqueness. Thus $y\in A$.
$\blacksquare$
