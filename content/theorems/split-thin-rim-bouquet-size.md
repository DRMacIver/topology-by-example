---
name: Cardinality of split thin rim bouquets
kind: transfer
operator: split-thin-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rim_size
lean_proof: "TopologyByExample.SeqTreeBouquet.rim_size X"
---
## Statement

For nonempty $X$ the [split thin rim bouquet](../operators/split-thin-rim-bouquet.md) over $X$ has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $X$ is a subset of the bouquet, which is the union of $|X|$ copies of the [sequentially discrete thin rim tree](../spaces/seq-thin-rim-tree/index.md). This model has [at most $2^{\mathfrak c}$ points](../spaces/seq-thin-rim-tree/cardinality-at-most-2-to-c.md), so the bouquet has at most $|X|\cdot2^{\mathfrak c}$ points. $\blacksquare$
