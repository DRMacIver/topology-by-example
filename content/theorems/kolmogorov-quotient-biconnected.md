---
name: The Kolmogorov quotient of a biconnected space is biconnected
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.biconnected, result.biconnected]
status: lean
lean: TopologyByExample.KolmogorovQuotient.biconnectedSpace_of
lean_proof: "fun _ ↦ TopologyByExample.KolmogorovQuotient.biconnectedSpace_of"
---
## Statement

If $X$ is [biconnected](../properties/biconnected.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is biconnected.

## Proof

Any partition of $\operatorname{KQ}(X)$ into two disjoint connected sets pulls back under $q$ to a partition of $X$ into two disjoint connected sets; one must have at most one point, so its image under $q$ has at most one point as well. $\blacksquare$
