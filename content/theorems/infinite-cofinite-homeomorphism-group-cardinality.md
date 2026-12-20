---
name: The size of the homeomorphism group of an infinite cofinite space
kind: general
concerns:
  properties: [has-cofinite-topology, finite, countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HasCofiniteTopology.mk_homeomorph
---
## Statement

Let $X$ be an infinite set with the
[cofinite topology](../properties/has-cofinite-topology.md). Its
homeomorphism group has cardinality $2^{|X|}$.

## Proof

Every permutation of $X$ preserves finiteness of complements, so every
permutation is a homeomorphism. Partition $X$ into $|X|$ pairs and
independently choose whether to swap each pair. This gives at least
$2^{|X|}$ permutations. Their graphs are subsets of $X\times X$, so
there are at most $2^{|X\times X|}=2^{|X|}$ of them. $\blacksquare$
