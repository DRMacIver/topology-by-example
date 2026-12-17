---
name: A Kolmogorov quotient is path connected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.pathPreconnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is path connected](../properties/path-connected.md) if and only if $X$ does.

## Proof

Any path in $X$ pushes forward along $q$. Conversely, a path $\gamma$ from $q(a)$ to $q(b)$ in $\operatorname{KQ}(X)$ lifts via a continuous section $s$, replacing the endpoints $s(\gamma(0))$ and $s(\gamma(1))$ with the indistinguishable points $a$ and $b$ without affecting continuity. $\blacksquare$
