---
name: Size of loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_cardinality
lean_proof: "TopologyByExample.LiphamAmalgam.loose_cardinality X"
---
## Statement

Let $X$ be a nonempty space. If $X$ has [at most $2^{\aleph_0}$ points](../properties/cardinality-at-most-c.md), then the [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over $X$ has [exactly $2^{\aleph_0}$ points](../properties/cardinality-c.md). If $X$ has [$2^{2^{\aleph_0}}$ points](../properties/cardinality-2-to-c.md), then so has the bouquet. The bouquet has [at most $2^{2^{\aleph_0}}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has, and if the bouquet has at most $2^{\aleph_0}$ points, so has $X$.

## Proof

The [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) $Y$ has [$2^{\aleph_0}$ points](../spaces/cantor-tree-metric-amalgam/cardinality-c.md). The bouquet contains $X$ and a copy of $Y$, and it is the union of $|X|$ copies of $Y$. So it has exactly $\max(|X|,2^{\aleph_0})$ points, and all statements follow. $\blacksquare$
