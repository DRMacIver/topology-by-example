---
name: Cardinality of Arens bridge trees with bare points
kind: transfer
operator: bare-arens-bridge-tree
clauses:
  - [~arg1.countable, result.countable]
  - [~result.countable, arg1.countable]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-c]
  - [~arg1.cardinality-less-than-c, result.cardinality-less-than-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ArensTree.bareTree_size
lean_proof: "TopologyByExample.ArensTree.bareTree_size X"
---
## Statement

The [Arens bridge tree with bare points](../operators/bare-arens-bridge-tree.md) over a space $X$ is [countable](../properties/countable.md) if and only if $X$ is. It has [$\mathfrak c$ points](../properties/cardinality-c.md), [fewer than $\mathfrak c$ points](../properties/cardinality-less-than-c.md) or [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

Let $T$ be the tree, and let $Z$ and $I$ be the bridge and the index set from its definition. The space $X$ is a subset of $T$. Every vertex is determined by a point of $X$ or an apex and a finite sequence of elements of $I\times Z$, which record the copies and the points in them that lead to it. The set $Z$ is countable. Since $I$ is countable, we have $|X|\le|T|\le\max(|X|,\aleph_0)$. All statements follow. $\blacksquare$
