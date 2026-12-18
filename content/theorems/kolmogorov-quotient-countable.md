---
name: The Kolmogorov quotient of a countable space is countable
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.countable, result.countable]
status: lean
lean: TopologyByExample.KolmogorovQuotient.countable_of_countable
lean_proof: "fun _ ↦ TopologyByExample.KolmogorovQuotient.countable_of_countable"
---
## Statement

If $X$ is [countable](../properties/countable.md), then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is countable.

## Proof

The quotient map $q : X \to \operatorname{KQ}(X)$ is surjective, and the image of a countable set is countable. $\blacksquare$
