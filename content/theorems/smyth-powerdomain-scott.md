---
name: The Smyth powerdomain of a metrizable space is a Scott space
kind: transfer
operator: smyth-powerdomain
clauses:
  - ['~arg1.metrizable', result.scott]
status: lean
lean: TopologyByExample.SmythPowerdomain.scottTopologySpace
---
## Statement

If $X$ is [metrizable](../properties/metrizable.md), then its [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal{P}_S(X)$ is a [Scott space](../properties/scott.md).

## Proof

Every upper Vietoris open set is upward-closed under reverse inclusion and inaccessible by directed suprema (intersections of filtered families of compact sets). Conversely, fix a compatible metric on $X$ and let $G \subseteq \mathcal{P}_S(X)$ be Scott open for reverse inclusion. If $K \in G$ had no box neighbourhood $\square U \subseteq G$, then for every $n \in \mathbb{N}$ there would exist a compact set $L_n \subseteq B(K, 1/(n+1))$ outside $G$. The decreasing sequence $M_n = K \cup \bigcup_{j \ge n} L_j$ consists of compact sets with intersection $K \in G$, contradicting Scott openness of $G$. Hence $G$ is open in the upper Vietoris topology. $\blacksquare$
