---
name: A Kolmogorov quotient satisfies the countable chain condition iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableChainCondition_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [satisfies the countable chain condition](../properties/countable-chain-condition.md) if and only if $X$ does.

## Proof

Because every open set of $X$ is saturated, $q$ and $q^{-1}$ give a bijection between families of pairwise disjoint nonempty open sets in $X$ and in $\operatorname{KQ}(X)$. $\blacksquare$
