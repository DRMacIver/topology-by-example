---
name: Cardinality of Hausdorff spaces of countable spread under a partition principle
kind: implication
hypotheses: [t2, countable-spread]
conclusion: cardinality-at-most-c
axioms: [continuum-partition]
status: lean
lean: TopologyByExample.ContinuumPartition.hausdorff_cardinality
lean_proof: "@TopologyByExample.ContinuumPartition.hausdorff_cardinality X t h2 a1 h1"
references:
- source: dow-juhasz-2025
  locator: 'Theorem 2.5(1)'
---
## Statement

Under the [partition principle at the continuum](../axioms/continuum-partition.md),
every [Hausdorff](../properties/t2.md) space of
[countable spread](../properties/countable-spread.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

For any $x$ the set $X\setminus\{x\}$ is
[$\theta$-open](continuum-partition-theta-opens.md). Indeed, separate
each $y\ne x$ from $x$ by disjoint open neighbourhoods. The closure
of the neighbourhood of $y$ misses $x$. Distinct points give distinct
complements and there are at most $\mathfrak c$ such sets. $\blacksquare$
