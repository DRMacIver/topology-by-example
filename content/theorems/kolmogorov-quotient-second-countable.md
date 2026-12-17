---
name: A Kolmogorov quotient is second countable iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.KolmogorovQuotient.secondCountableTopology_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is second countable](../properties/second-countable.md) if and only if $X$ does.

## Proof

Second countability passes back along inducing maps. Both $q : X \to \operatorname{KQ}(X)$ and any section $s : \operatorname{KQ}(X) \to X$ are continuous inducing maps. $\blacksquare$
