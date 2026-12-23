---
name: Cardinality of split thin bridge bouquets
kind: transfer
operator: split-thin-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SeqTreeBouquet.thin_size
lean_proof: "TopologyByExample.SeqTreeBouquet.thin_size X"
---
## Statement

For nonempty $X$ the [split thin bridge bouquet](../operators/split-thin-bridge-bouquet.md) over $X$ has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $X$ is a subset of the bouquet, which is the union of $|X|$ copies of the [sequentially discrete thin bridge tree](../spaces/seq-thin-bridge-tree/index.md). This model has [at most $2^{\mathfrak c}$ points](../spaces/seq-thin-bridge-tree/cardinality-at-most-2-to-c.md), so the bouquet has at most $|X|\cdot2^{\mathfrak c}$ points. $\blacksquare$
