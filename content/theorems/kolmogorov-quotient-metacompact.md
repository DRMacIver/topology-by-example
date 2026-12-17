---
name: A Kolmogorov quotient is metacompact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.metacompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is metacompact](../properties/metacompact.md) if and only if $X$ does.

## Proof

Open covers and point-finite open refinements correspond bijectively via $q$ and $q^{-1}$ because every open set of $X$ is saturated. $\blacksquare$
