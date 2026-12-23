---
name: Cardinality of complete norm-shell bouquets
kind: transfer
operator: complete-norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ShellBouquet.baire_size
lean_proof: "TopologyByExample.ShellBouquet.baire_size X"
---
## Statement

For nonempty $X$ the [complete norm-shell bouquet](../operators/complete-norm-shell-bouquet.md) over $X$ has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The space $X$ is a subset of the bouquet, which is the union of $|X|$ copies of the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). This model has [at most $2^{\mathfrak c}$ points](../spaces/erdos-split-dispersion-baire/cardinality-at-most-2-to-c.md), so the bouquet has at most $|X|\cdot2^{\mathfrak c}$ points. $\blacksquare$
