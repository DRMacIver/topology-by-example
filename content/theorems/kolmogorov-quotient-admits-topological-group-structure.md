---
name: "Topological group structures pass to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.admits-topological-group-structure, result.admits-topological-group-structure]
status: lean
lean: TopologyByExample.KolmogorovQuotient.admitsTopologicalGroupStructure
---
## Statement

If a space admits [a topological group structure](../properties/admits-topological-group-structure.md), then so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

In a topological group two points are indistinguishable exactly when they lie in the same coset of the closure $N$ of the identity, a normal subgroup. So, if $X$ is a topological group, $X_0$ is the quotient group $X/N$ with the quotient topology, which is a topological group. $\blacksquare$
