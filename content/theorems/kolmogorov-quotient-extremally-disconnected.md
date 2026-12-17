---
name: A Kolmogorov quotient is extremally disconnected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.KolmogorovQuotient.extremallyDisconnected_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ does.

## Proof

Since $q$ is an open inducing surjection, $q^{-1}(\overline{V}) = \overline{q^{-1}(V)}$ for every set $V$, and a set in $\operatorname{KQ}(X)$ is open if and only if its preimage in $X$ is open. Thus closures of open sets are open in $\operatorname{KQ}(X)$ if and only if they are in $X$. $\blacksquare$
