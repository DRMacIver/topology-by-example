---
name: 'The set of prefixes of the words in a compact subset of a filter tree is compact'
kind: general
concerns: {properties: [compact, k-lindelof]}
status: lean
lean: TopologyByExample.FilterTree.compact_prefixes
---
## Statement

If $K$ is a [compact](../properties/compact.md) subset of a
[filter tree](filter-tree-monotonically-normal.md), then the set $P(K)$ of
all prefixes of words in $K$, including the words in $K$ themselves,
is compact.

## Proof

Take an open cover of $P(K)$. For each $s\in K$, choose a basic
star at $s$ inside some cover member. A finite family of these
stars covers $K$. For any word in a selected star, every prefix
is either in that star or is a proper prefix of the centre.
Thus the corresponding cover members cover $P(K)$ apart from at
most finitely many prefixes of the finitely many centres.
Finitely many further members suffice. $\blacksquare$
