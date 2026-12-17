---
name: A Kolmogorov quotient is countably paracompact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countably-paracompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablyParacompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is countably paracompact](../properties/countably-paracompact.md) if and only if $X$ does.

## Proof

Countable open covers and locally finite open refinements correspond bijectively under $q$ and $q^{-1}$, since $q$ is an open inducing surjection. $\blacksquare$
