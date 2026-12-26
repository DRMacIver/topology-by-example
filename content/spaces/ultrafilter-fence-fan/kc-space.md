---
value: true
status: lean
lean: TopologyByExample.UltrafilterFenceFan.kc
---
Let $K$ be compact. It meets each $V(m,n)$ in a finite set. Indeed, if
the set of indices $k$ with $v(m,n,k)\in K$ were infinite, it would
have an infinite subset $S$ outside $p$. Split the indices into two
infinite sets and use that $p$ cannot contain both.

Then $\{v(m,n,k):k\in S\}$ is closed and discrete. The points are
isolated, the apex has the disjoint tail $T_{n+1}$, and at the edges
the complement satisfies the neighbourhood condition because
$\mathbb N\setminus S\in p$. This would give an infinite closed
discrete subspace of $K$, contradicting compactness.

It follows that the complement of $K$ satisfies the edge condition,
since $p$ contains all cofinite sets. If $a\notin K$, cover $K$ by
the increasing open sets consisting of edges at heights less than $N$
and isolated points at heights at most $N$. Compactness gives a single
member covering $K$, so $T_{N+1}$ misses $K$. Thus the complement is
open at the apex too. $\blacksquare$

In particular the space is [coherent](../../theorems/kc-implies-coherent.md).
