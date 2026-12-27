---
name: 'The criterion for a coarser metric'
order: 13
when: [selective]
status: lean
lean: TopologyByExample.IsolatedTwins.Data.tests
---
## Statement

For a selective $K$ the following conditions are equivalent.

1. $A$ is countable.
2. $K$ admits a [separable metrizable compression](../../../properties/separable-compression.md).
3. $K$ is [submetrizable](../../../properties/submetrizable.md).

## Proof

*From countably many pairs to a separable metric.* The
[binary tests](binary.md) give a continuous injection into Cantor
space. Pull back the topology of its image.

*From a separable metric to a metric.* The same coarser topology
witnesses submetrizability.

*From a metric to countably many pairs.* A set closed and discrete
in any coarser topology is still closed discrete in $K$, so the
coarser metric has [countable extent](../values/countable-extent.md).
For each positive integer $n$, a maximal $1/n$-separated set
is closed discrete and hence countable. The union of these sets
is dense by maximality. Thus the metric space is second countable.
The [coincidence theorem](collapse.md) applied to the identity
map into it forces $A$ to be countable. $\blacksquare$
