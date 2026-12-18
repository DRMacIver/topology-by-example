---
name: A Kolmogorov quotient is paracompact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.paracompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is paracompact](../properties/paracompact.md) if and only if $X$ does.

## Proof

Open covers and locally finite open refinements correspond bijectively via $q$ and $q^{-1}$, because $q$ is an open inducing surjection. $\blacksquare$
