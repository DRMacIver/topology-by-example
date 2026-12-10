---
name: The Smyth powerdomain of any space is $T_0$
kind: transfer
operator: smyth-powerdomain
clauses:
  - [result.t0]
status: lean
lean: TopologyByExample.SmythPowerdomain.t0Space
---
## Statement

For every topological space $X$, the [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal{P}_S(X)$ is [$T_0$](../properties/t0.md).

## Proof

If $K, L \in \mathcal{P}_S(X)$ are distinct, then without loss of generality $K \not\subseteq L$. Since $L$ is saturated, there exists an open set $U \subseteq X$ with $L \subseteq U$ and $K \not\subseteq U$. The basic open box $\square U$ then contains $L$ and omits $K$. $\blacksquare$
