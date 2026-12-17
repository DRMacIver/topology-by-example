---
name: A Kolmogorov quotient is σ-compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is σ-compact](../properties/sigma-compact.md) if and only if $X$ does.

## Proof

Compact subsets transfer in both directions via $q$ and $q^{-1}$, so countable coverings by compact sets in $X$ correspond to countable coverings by compact sets in $\operatorname{KQ}(X)$. $\blacksquare$
