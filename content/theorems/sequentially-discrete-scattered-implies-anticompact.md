---
name: Scattered sequentially discrete spaces are anticompact
kind: implication
hypotheses: [sequentially-discrete, scattered]
conclusion: anticompact
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace
---
## Statement

Every [scattered](../properties/scattered.md) [sequentially discrete](../properties/sequentially-discrete.md) space is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be a compact subspace; it is again scattered and sequentially discrete. Call an open subset of $K$ *thin* if every closed subset of $K$ inside it is finite. In a sequentially discrete space every point, and indeed every finite set, has an open neighbourhood missing infinitely many points of a given infinite set (see [the hereditarily Lindelöf case](sequentially-discrete-hereditarily-lindelof-implies-anticompact.md)). Using this, a closed set $F$ covered by thin sets $T_1, \dots, T_k$ is finite, by induction on $k$: the closed set $F \setminus T_k$ is finite by induction, and if $F$ were infinite, an open $O \supseteq F \setminus T_k$ missing infinitely many points of $F$ would make $F \setminus O$ an infinite closed subset of $T_k$. Hence, by compactness, every closed subset of the union $G$ of the thin sets is finite. If $G \ne K$, the complement of $G$ has an isolated point $p$, with an open neighbourhood $V$ meeting $K \setminus G$ only in $p$. As $V$ is not thin, it contains an infinite closed set $C$, and an open $O \ni p$ missing infinitely many points of $C$ makes $C \setminus O$ an infinite closed subset of $G$, a contradiction. So $G = K$, and $K$ itself is finite. $\blacksquare$
