---
name: A Kolmogorov quotient is sequentially compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sequentially-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.seqCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is sequentially compact](../properties/sequentially-compact.md) if and only if $X$ does.

## Proof

Because $q$ is inducing and surjective with section $s$, a sequence in $X$ has a convergent subsequence if and only if its $q$-image has one in $\operatorname{KQ}(X)$. $\blacksquare$
