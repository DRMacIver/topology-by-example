---
name: A Kolmogorov quotient is semiregular iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: semiregular
status: lean
lean: TopologyByExample.KolmogorovQuotient.semiregularSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is semiregular](../properties/semiregular.md) if and only if $X$ does.

## Proof

Because $q$ is an open inducing surjection, a set in $\operatorname{KQ}(X)$ is regular open if and only if its preimage in $X$ is regular open, and topological bases transfer bijectively under $q^{-1}$. $\blacksquare$
