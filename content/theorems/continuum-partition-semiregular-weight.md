---
name: 'Weight of semiregular spaces of countable spread under a partition principle'
kind: implication
hypotheses: [semiregular, countable-spread]
conclusion: weight-at-most-c
axioms: [continuum-partition]
status: lean
lean: TopologyByExample.ContinuumPartition.semiregular
lean_proof: "@TopologyByExample.ContinuumPartition.semiregular X t h2 h1 a1"
---
## Statement

Under the [partition principle at the continuum](../axioms/continuum-partition.md),
every [semiregular](../properties/semiregular.md) space of
[countable spread](../properties/countable-spread.md) has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ regular open sets](continuum-partition-regular-opens.md).
By semiregularity they form a base. $\blacksquare$
