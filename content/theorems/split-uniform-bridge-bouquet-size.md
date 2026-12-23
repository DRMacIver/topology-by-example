---
name: Cardinality of split uniform bridge bouquets
kind: transfer
operator: split-uniform-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SeqTreeBouquet.uniform_size
lean_proof: "TopologyByExample.SeqTreeBouquet.uniform_size X"
---
## Statement

For nonempty $X$ the [split uniform bridge bouquet](../operators/split-uniform-bridge-bouquet.md) over $X$ has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $X$ is a subset of the bouquet, which is the union of $|X|$ copies of the [sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree/index.md). This model has [at most $2^{\mathfrak c}$ points](../spaces/seq-uniform-bridge-tree/cardinality-at-most-2-to-c.md), so the bouquet has at most $|X|\cdot2^{\mathfrak c}$ points. $\blacksquare$
