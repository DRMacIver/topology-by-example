---
name: A Kolmogorov quotient is pseudocompact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: pseudocompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.pseudocompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is pseudocompact](../properties/pseudocompact.md) if and only if $X$ does.

## Proof

Because $\mathbb{R}$ is $T_0$, every continuous real-valued function on $X$ is constant on indistinguishability classes and therefore factors uniquely through $q$ with the same range. $\blacksquare$
