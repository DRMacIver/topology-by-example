---
name: 'Every subset is a countable intersection of open sets'
order: 4
status: lean
lean: TopologyByExample.MooreGraphs.Data.isGδ
---
## Statement

Every subset $S$ of $X(A)$ is a $G_\delta$.

## Proof

For each $k$ set $W_k=\bigcup_{p\in S}U_k(p)$.
These open sets contain $S$. A vertex outside $S$ belongs to
none of them. An edge outside $S$ is absent as soon as $k$
exceeds both its levels. Thus $S=\bigcap_k W_k$. $\blacksquare$
