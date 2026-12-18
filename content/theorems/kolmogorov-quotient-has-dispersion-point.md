---
name: The Kolmogorov quotient of a space with a dispersion point has a dispersion point
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.has-dispersion-point, result.has-dispersion-point]
status: lean
lean: TopologyByExample.KolmogorovQuotient.hasDispersionPoint_of
lean_proof: "fun _ ↦ TopologyByExample.KolmogorovQuotient.hasDispersionPoint_of"
---
## Statement

If $X$ [has a dispersion point](../properties/has-dispersion-point.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ has a dispersion point.

## Proof

If $p \in X$ is a dispersion point, a continuous section $s : \operatorname{KQ}(X) \to X$ embeds $\operatorname{KQ}(X) \setminus \{q(p)\}$ into the totally disconnected subspace $X \setminus \{p\}$, so $q(p)$ is a dispersion point of $\operatorname{KQ}(X)$. $\blacksquare$
