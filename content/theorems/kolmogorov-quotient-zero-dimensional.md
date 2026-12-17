---
name: A Kolmogorov quotient is zero-dimensional iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.KolmogorovQuotient.zeroDimensionalSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ does.

## Proof

Because $q$ is an open inducing surjection, clopen sets correspond bijectively under $q$ and $q^{-1}$, preserving clopen bases. $\blacksquare$
