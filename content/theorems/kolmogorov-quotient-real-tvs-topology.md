---
name: "Real vector space topologies pass to the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.real-tvs-topology, result.real-tvs-topology]
status: lean
lean: TopologyByExample.KolmogorovQuotient.realVectorTopologySpace
---
## Statement

If a space has [a real TVS topology](../properties/real-tvs-topology.md), then so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The closure $N$ of zero in a real topological vector space is a linear subspace, and two points are indistinguishable exactly when their difference lies in $N$. So $X_0$ is the quotient vector space by $N$ with the quotient topology, which is a topological vector space. $\blacksquare$
