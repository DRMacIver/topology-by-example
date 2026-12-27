---
name: 'A compactness dichotomy for almost discrete T₁ spaces'
kind: implication
hypotheses: [almost-discrete, t1, compact-open-homeo-group, ~compact]
conclusion: anticompact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.anticompact_of_compactOpen
---
## Statement

For an [almost discrete](../properties/almost-discrete.md)
[$T_1$](../properties/t1.md) space $X$, the compact-open topology
makes $\mathrm{Homeo}(X)$ a topological group if and only if
$X$ is [compact](../properties/compact.md) or
[anticompact](../properties/anticompact.md).

## Proof

In the [general criterion](almost-discrete-compact-open-characterization.md)
the intersection of the neighbourhoods of the exceptional point
$p$ is $\{p\}$, by $T_1$. Removing a single point does not change
whether a set is finite. $\blacksquare$
