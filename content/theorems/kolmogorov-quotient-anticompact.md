---
name: The Kolmogorov quotient of an anticompact space is anticompact
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.anticompact, result.anticompact]
status: lean
lean: TopologyByExample.KolmogorovQuotient.anticompactSpace_of
lean_proof: "fun _ ↦ TopologyByExample.KolmogorovQuotient.anticompactSpace_of"
---
## Statement

If $X$ is [anticompact](../properties/anticompact.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is anticompact.

## Proof

For any compact $K \subseteq \operatorname{KQ}(X)$, its preimage $q^{-1}(K)$ is compact in $X$, hence finite; therefore $K = q(q^{-1}(K))$ is finite. $\blacksquare$
