---
name: 'Escaping tails give every compact set a neighbourhood containing only finitely many indexed sets'
kind: general
concerns:
  properties: [compact, k-lindelof]
status: lean
lean: TopologyByExample.BranchHedgehog.few_compact_sets
---
## Statement

Let $P$ be a [compact](../properties/compact.md) space. In a
space $X$ let $C_p\subseteq X$ and let $(a_{p,n})_{n\geq 0}$
be a sequence for each $p\in P$. Suppose the following hold.

* For each $p$, every point of $X$ has a neighbourhood
  eventually missed by $(a_{p,n})_n$.
* For each $p$ and $n$ there is a neighbourhood of $p$ in
  which every $q\ne p$ satisfies
  $C_q\cap\{a_{p,m}:m\geq n\}\ne\varnothing$.

Then each compact set $K\subseteq X$ has an open neighbourhood
$U$ such that $C_q\subseteq U$ for only finitely many $q$.
The $C_q$ themselves need not be compact.

## Proof

For each $p$, cover $K$ by finitely many open sets eventually
missed by its sequence. Their union $U_p$ misses a whole tail.
Choose an open neighbourhood $V_p$ of $p$ such that every
$C_q$ with $q\in V_p\setminus\{p\}$ meets this tail.

Take finitely many $V_p$ covering $P$ and intersect the
corresponding $U_p$. This open set contains $K$, and a set
$C_q$ can be contained in it only if $q$ is one of the
finitely many selected indices. $\blacksquare$
