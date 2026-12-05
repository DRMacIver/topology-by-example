---
name: Graph portions over open intervals are connected
status: lean
lean: TopologyByExample.OscillatoryGraph.isPreconnected_preimage_projection
order: 5
---
## Statement

If $U\subseteq\mathbb R$ is open and connected, then $\pi^{-1}(U)\subseteq G$ is
connected. The empty set is permitted.

## Proof

If $U$ is empty, so is $\pi^{-1}(U)$. Otherwise apply the
[connectedness argument](../connected.md) within $U$. A separation of the graph
portion would give two horizontal traces whose closures in $U$ meet in a
nonempty countable relatively closed set $M$. Since $U$ is an open subspace of
the real line, $M$ is completely metrizable. The Baire theorem gives an isolated
point $t$ of $M$.

Choose the neighbourhood of $t$ inside $U$. Bilateral approach to $(t,g(t))$
again supplies points of its own side to the left and right. The interval
between them lies within that neighbourhood. Connectedness of the two intervals
on either side of $t$ then excludes the other trace from a neighbourhood of $t$,
contradicting its closure membership. $\blacksquare$
