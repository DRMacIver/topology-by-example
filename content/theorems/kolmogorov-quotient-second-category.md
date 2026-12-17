---
name: A Kolmogorov quotient is of second category iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: second-category
status: lean
lean: TopologyByExample.KolmogorovQuotient.not_isMeagre_univ_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is of second category](../properties/second-category.md) if and only if $X$ does.

## Proof

Because $q$ is an open inducing surjection, $q$ and $q^{-1}$ preserve closures and interiors, so nowhere dense sets and countable unions of nowhere dense sets transfer in both directions. $\blacksquare$
