---
name: Connectedness and category of uniform Arens bridge trees with bare points
kind: transfer
operator: bare-uniform-arens-bridge-tree
clauses:
  - [result.strongly-connected]
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
  - [~result.second-category]
status: lean
lean: TopologyByExample.ArensTree.bareUniformTree_dispersion
lean_proof: "⟨(TopologyByExample.ArensTree.bareUniformTree_dispersion X).1, (TopologyByExample.ArensTree.bareUniformTree_dispersion X).2.1, (TopologyByExample.ArensTree.bareUniformTree_dispersion X).2.2.1, not_not_intro (TopologyByExample.ArensTree.bareUniformTree_dispersion X).2.2.2⟩"
---
## Statement

The [uniform Arens bridge tree with bare points](../operators/bare-uniform-arens-bridge-tree.md) over a space $X$ is [strongly connected](../properties/strongly-connected.md) and [meagre](../properties/second-category.md). It has no [countable dispersion set](../properties/has-countable-dispersion-set.md). If $X$ is [totally disconnected](../properties/totally-disconnected.md), then the tree is [biconnected](../properties/biconnected.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. The proof for the [Arens bridge tree with bare points](bare-arens-bridge-tree-dispersion.md) that the tree is strongly connected and meagre, that it is biconnected if $X$ is totally disconnected, and that the set $S_J$ of all descendants of the apexes $a_i$ with $i\in J$ is connected for $J\in\mathcal U$ uses only that $\mathcal U$ has no finite members. So it applies here.

*The tree has no countable dispersion set.* Let $D$ be a countable subset of $T$, and let $J$ be the set of all $i$ such that no point of $D$ is a descendant of $a_i$. The complement of $J$ is countable, so $J\in\mathcal U$. The set $S_J$ is connected, disjoint from $D$, and contains more than one apex. So $T\setminus D$ is not totally disconnected. $\blacksquare$
