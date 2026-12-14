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

Let $K$ be a compact subspace; it is again scattered and sequentially discrete. Call an open subset of $K$ *thin* if every closed subset of $K$ inside it is finite. In a sequentially discrete space every infinite closed set $C$ and every point $p$ admit an open $O \ni p$ missing infinitely many points of $C$; using this, an induction shows that a closed set covered by finitely many thin sets is finite, so by compactness every closed subset of the union $G$ of the thin sets is finite. If $G \ne K$, the complement of $G$ has an isolated point $p$, with an open neighbourhood $V$ meeting $K \setminus G$ only in $p$. As $V$ is not thin, it contains an infinite closed set $C$, and an open $O \ni p$ missing infinitely many points of $C$ makes $C \setminus O$ an infinite closed subset of $G$, a contradiction. So $G = K$, and $K$ itself is finite. $\blacksquare$
