---
value: false
status: lean
lean: TopologyByExample.LeastDominating.not_menger
---
Suppose $D$ were Menger. For each $n$ cover $D$ by the open sets
$\{f\in D:f(n)<k\}$, with $k\in\mathbb N$.

Partition $\mathbb N$ into infinitely many infinite blocks. On each
block apply the Menger property to the covers indexed by that block.
For each $n$ choose $g(n)$ at least as large as the finitely many
indices $k$ selected for $n$. Every $f\in D$ then satisfies
$f(n)<g(n)$ for some $n$ in each block. No member of $D$ eventually
dominates $g$, a contradiction. $\blacksquare$
