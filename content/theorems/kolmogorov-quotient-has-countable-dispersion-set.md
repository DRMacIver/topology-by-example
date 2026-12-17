---
name: The Kolmogorov quotient of a space with a countable dispersion set has a countable dispersion set
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.KolmogorovQuotient.hasCountableDispersionSet_of
lean_proof: "fun _ ↦ TopologyByExample.KolmogorovQuotient.hasCountableDispersionSet_of"
---
## Statement

If $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ has a countable dispersion set.

## Proof

If $D \subseteq X$ is countable with $X \setminus D$ totally disconnected, then $q(D)$ is countable and any continuous section embeds $\operatorname{KQ}(X) \setminus q(D)$ into $X \setminus D$, which is totally disconnected. $\blacksquare$
