---
value: true
status: lean
lean: TopologyByExample.PosetTwoZeros.scatteredSpace
---
Order $X$ by the reverse $\preceq$ of its order: $x \preceq y$ if $x \ge y$. Every nonempty subset
$S$ of $X$ has a minimal element for $\preceq$, that is, a maximal element for $\le$: if $S$
contains some $1/n$, the largest such point is maximal in $S$, since only points $1/m$ lie above
$1/n$; otherwise $S \subseteq \{-1, 0_a, 0_b\}$, and $0_a$ or $0_b$ is maximal in $S$ if $S$
contains one of them, while otherwise $S = \{-1\}$. For each $a$ the set
$\{x : x \preceq a\} = \{x : x \ge a\}$ is an upper set, hence open. So the space is scattered, by
the theorem that
[a space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered](../../theorems/well-founded-order-closed-rays-open-scattered.md).
$\blacksquare$
