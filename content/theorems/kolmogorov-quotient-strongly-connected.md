---
name: A Kolmogorov quotient is strongly connected iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyConnectedSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is strongly connected](../properties/strongly-connected.md) if and only if $X$ does.

## Proof

Because $\mathbb{R}$ is $T_0$, continuous real-valued functions on $X$ factor uniquely through $q$, so every continuous real function on $X$ is constant if and only if every continuous real function on $\operatorname{KQ}(X)$ is constant. $\blacksquare$
