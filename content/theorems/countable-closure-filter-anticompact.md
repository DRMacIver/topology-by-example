---
name: A sequentially compact alphabet and the countable-closure filter
kind: general
concerns: {properties: [sequentially-compact, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.CountableClosure.no_limit
---
## Statement

On a Hausdorff sequentially compact alphabet $I$ take the
**countable-closure filter**
$$
\mathcal F=\{A\subseteq I:\overline{I\setminus A}\text{ is countable}\}.
$$
No sequence in $I$ is eventually in every member of $\mathcal F$.

## Proof

Any sequence has a convergent subsequence. The range of this
subsequence together with its limit is countable and compact,
hence closed since $I$ is Hausdorff. Its complement is a filter
member missed by infinitely many terms. $\blacksquare$
