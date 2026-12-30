---
name: 'No sequence converges along the countable-closure filter of a sequentially compact Hausdorff space'
kind: general
concerns: {properties: [sequentially-compact, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.CountableClosure.no_limit
---
## Statement

For a space $I$ let the **countable-closure filter** be
$$
\mathcal F=\{A\subseteq I:\overline{I\setminus A}\text{ is countable}\}.
$$
It is a filter, possibly containing $\varnothing$, since the closure of a
union of two sets is the union of their closures.

If $I$ is [Hausdorff](../properties/t2.md) and
[sequentially compact](../properties/sequentially-compact.md), then no
sequence in $I$ is eventually in every member of $\mathcal F$.

## Proof

Any sequence has a convergent subsequence. The range of this
subsequence together with its limit is countable and compact,
hence closed since $I$ is Hausdorff. Its complement is a filter
member missed by infinitely many terms. $\blacksquare$
