---
name: 'KC $k_1$-spaces with only countable compact sets are sequential'
kind: implication
hypotheses: [k1-space, kc-space, compact-sets-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_kc_of_compactCountable
lean_proof: >-
  @TopologyByExample.CompactRadialLayers.sequential_kc_of_compactCountable X t h1 h2 h3
---
## Statement

Every [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
with [only countable compact subsets](../properties/compact-sets-countable.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Every compact subspace is countable,
so is hereditarily Lindelöf. The
[compact intersection test](compact-subspaces-hereditarily-lindelof-tests.md)
shows that $A\cap K$ is compact for each compact $K$. Hence it is
closed in the whole space by KC and in particular closed in $K$.
The $k_1$ property gives closedness of $A$. $\blacksquare$
