---
name: A nodec duplicate with uncountable fibres requires a discrete space
kind: transfer
operator: uncountable-duplicate
clauses:
  - [~result.nodec, arg1.discrete]
status: lean
lean: TopologyByExample.UncountableDuplicate.discrete_of_nodec
---
## Statement

If the [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [nodec](../properties/nodec.md), then $X$ is
[discrete](../properties/discrete.md).

## Proof

The copy $i(X)$ is closed and its complement, the set of leaves,
is [dense](uncountable-duplicate-dense-isolated-points.md).
Hence every subset of $i(X)$ is nowhere dense. In a nodec space
each such subset is closed, so $i(X)$ is discrete. $\blacksquare$
