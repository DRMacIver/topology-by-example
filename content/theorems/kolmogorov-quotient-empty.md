---
name: A Kolmogorov quotient is empty iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: empty-space-property
status: lean
lean: TopologyByExample.KolmogorovQuotient.isEmpty_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is [empty](../properties/empty-space-property.md) if and only if $X$ is empty.

## Proof

The quotient map $q : X \to \operatorname{KQ}(X)$ is surjective, so its codomain is empty if and only if its domain is empty. $\blacksquare$
