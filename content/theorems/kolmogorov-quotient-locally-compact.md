---
name: A Kolmogorov quotient is locally compact iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallyCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is locally compact](../properties/locally-compact.md) if and only if $X$ does.

## Proof

Neighbourhoods and compact sets correspond under $q$ and $q^{-1}$ because $q$ is an open inducing surjection, so every point of $X$ has a neighbourhood base of compact sets if and only if its equivalence class does in $\operatorname{KQ}(X)$. $\blacksquare$
