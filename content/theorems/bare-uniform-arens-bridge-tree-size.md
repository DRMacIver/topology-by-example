---
name: Cardinality of uniform Arens bridge trees with bare points
kind: transfer
operator: bare-uniform-arens-bridge-tree
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ArensTree.bareUniformTree_size
lean_proof: "TopologyByExample.ArensTree.bareUniformTree_size X"
---
## Statement

The [uniform Arens bridge tree with bare points](../operators/bare-uniform-arens-bridge-tree.md) over a space $X$ has [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md) if and only if $X$ has, and it has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has. If $X$ has [$\mathfrak c$ points](../properties/cardinality-c.md), then so has the tree. If the tree has [fewer than $\mathfrak c$ points](../properties/cardinality-less-than-c.md), then so has $X$.

## Proof

Let $T$ be the tree, and let $Z$ and $I$ be the bridge and the index set from its definition. The space $X$ is a subset of $T$. Every vertex is determined by a point of $X$ or an apex and a finite sequence of elements of $I\times Z$, which record the copies and the points in them that lead to it. The set $Z$ is countable. Since $|I|=\aleph_1$, we have $|X|\le|T|\le\max(|X|,\aleph_1)$. All statements follow, because $\aleph_1\le\mathfrak c$. $\blacksquare$
