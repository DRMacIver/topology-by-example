---
name: "Countably compact, P-space implies Sequentially compact"
kind: implication
hypotheses: [countably-compact, p-space]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) [P-space](../properties/p-space.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $X$ be a countably compact P-space and $(x_n)$ a sequence in $X$. By
[countable compactness](../properties/countably-compact.md) it has a cluster point $y$: every
neighbourhood of $y$ contains $x_n$ for infinitely many $n$. For each $n$ such that some
open set containing $y$ misses $x_n$, choose such a set $G_n$; for the other $n$ put
$G_n = X$. Since $X$ is a P-space, $W = \bigcap_n G_n$ is an open set containing $y$, so
$x_n \in W$ for infinitely many $n$. For each of these $n$ we have $x_n \in G_n$, so no
open set containing $y$ misses $x_n$. The subsequence formed by these terms lies
entirely in every neighbourhood of $y$, so it converges to $y$. $\blacksquare$
