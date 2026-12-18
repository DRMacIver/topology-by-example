---
name: Countably compact regular scattered spaces are sequentially compact
kind: implication
hypotheses: [regular, scattered, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompact_regular_scattered
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[regular](../properties/regular.md) [scattered](../properties/scattered.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

More generally, let $A$ be a countably compact subset of a regular scattered
space. For a sequence in $A$, the set of its cluster points in $A$ is nonempty
by countable compactness. Pick an isolated point $x$ of that set. Regularity
gives a closed neighbourhood $K$ of $x$ containing no other cluster point in $A$.

The sequence visits $K$ infinitely often. The subsequence of those visits
converges to $x$, for otherwise some open neighbourhood of $x$ would miss
infinitely many terms of the subsequence. Those terms would have a cluster
point in $A$ lying in $K$ outside that neighbourhood, a contradiction.
$\blacksquare$
