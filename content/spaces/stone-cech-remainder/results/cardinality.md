---
name: Cardinality of the remainder
status: lean
lean: TopologyByExample.StoneCechRemainder.cardinality
---
## Statement

The cardinality of $\mathbb N^*$ is $2^{\mathfrak c}$.

## Proof

The [space of all ultrafilters on $\mathbb N$ has cardinality $2^{\mathfrak c}$](../../stone-cech-naturals/results/cardinality.md). Its principal ultrafilters form a countable set. Deleting a set of strictly smaller cardinality from an infinite set leaves its cardinality unchanged, so the remainder also has cardinality $2^{\mathfrak c}$. $\blacksquare$
