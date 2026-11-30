---
property: anticompact
value: true
status: lean
lean: TopologyByExample.Fortissimo.anticompactSpace
---
Let $K$ be a compact subset of the space, and suppose that $K$ is infinite. Then $K \setminus \{p\}$
is infinite, so it contains a countably infinite set $T$. By the result that
[countable sets of points of $X$ are closed and discrete](../results/countable-closed-discrete.md),
$T$ is closed and its points are isolated in $T$. As a closed subset of the compact set $K$, the set
$T$ is compact. The singletons $\{t\}$, $t \in T$, are open sets of the space covering $T$, each
meeting $T$ in one point. By compactness finitely many of them cover $T$, so $T$ is finite. This
contradicts the choice of $T$, so $K$ is finite. $\blacksquare$

Since the space is also T₁ (its singletons are closed: a singleton of a point of $X$ is countable,
and $\{p\}$ contains $p$), it is sequentially discrete, by the theorem that
[anticompact T₁ spaces are sequentially discrete](../../../theorems/anticompact-t1-implies-sequentially-discrete.md).
