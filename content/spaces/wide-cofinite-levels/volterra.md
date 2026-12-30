---
value: true
status: lean
lean: TopologyByExample.WideCofiniteLevels.volterra
---
## Proof

Let $A$ and $B$ be nonempty $G_\delta$ sets. Choose $(n,a)\in A$
and $(m,b)\in B$. Each open set in a countable intersection defining
$A$ misses only finitely many points of $T_n$, so $T_n\setminus A$
is countable. Likewise $T_m\setminus B$ is countable.

Every nonempty open set [contains a tail](countable-pi-weight.md).
Choose a row in that tail with index at least $\max(m,n)$. Since
the row is uncountable, there is a point on it outside both
exceptional sets. This proves that $A\cap B$ is dense, in particular
when $A$ and $B$ are dense. $\blacksquare$
