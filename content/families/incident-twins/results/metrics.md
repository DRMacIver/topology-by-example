---
name: 'The number of twin pairs and coarser metrics'
order: 22
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.metrics
---
## Statement

Suppose $K$ is selective. Each of the following is equivalent
to countability of $A$.

1. $X$ is [submetrizable](../../../properties/submetrizable.md).
2. $X$ has a [separable compression](../../../properties/separable-compression.md).

## Proof

*Countability gives a separable metric.* Append to the [key](keys.md)
the indicators of all [clopen tails](tails.md) $V(a,0,0)$ for
$a\in A$. They separate the two anchors at each code, so the
combined map is a continuous injection. Its target is a countable
product of finite discrete spaces. Pull back the separable metric
topology of its image.

*Either metric condition gives countability.* A coarser metrizable
topology restricts to one on the [old subspace](tails.md).
The [metric criterion there](../../isolated-twin-deletions/results/compression.md)
forces $A$ to be countable. $\blacksquare$
