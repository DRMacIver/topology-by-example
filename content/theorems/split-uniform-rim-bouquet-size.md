---
name: Cardinality of split uniform rim bouquets
kind: transfer
operator: split-uniform-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rich_size
lean_proof: "TopologyByExample.SeqTreeBouquet.rich_size X"
---
## Statement

For nonempty $X$ the [split uniform rim bouquet](../operators/split-uniform-rim-bouquet.md) over $X$ has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $X$ is a subset of the bouquet, which is the union of $|X|$ copies of the [Baire sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree-baire/index.md). This model has [at most $2^{\mathfrak c}$ points](../spaces/seq-uniform-bridge-tree-baire/cardinality-at-most-2-to-c.md), so the bouquet has at most $|X|\cdot2^{\mathfrak c}$ points. $\blacksquare$
