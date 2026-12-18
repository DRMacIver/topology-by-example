---
name: A Kolmogorov quotient is first countable iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.KolmogorovQuotient.firstCountableTopology_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is first countable](../properties/first-countable.md) if and only if $X$ does.

## Proof

First countability passes back along inducing maps. Both $q : X \to \operatorname{KQ}(X)$ and any section $s : \operatorname{KQ}(X) \to X$ are continuous inducing maps. $\blacksquare$
