---
name: 'Space of orbits of a layered pairing over a space that is not ccc of cardinality $\mathfrak c$, with a separative order of the labels that has no maximal element'
aliases: []
family: layered-pairs
hypothesis: [no-maximal, separative, not-ccc, fixed-limit, continuum]
order: 5
witness: {X: 'TopologyByExample.LayeredPairs.Base (TopologyByExample.StoneCechRemainder) (TopologyByExample.BinaryTree) false', P: 'TopologyByExample.BinaryTree', R: 'TopologyByExample.LayeredPairs.pairing (TopologyByExample.StoneCechRemainder) (TopologyByExample.BinaryTree) false'}
witness_proofs:
  separative: 'TopologyByExample.BinaryTree.separative'
  not-ccc: 'TopologyByExample.LayeredPairs.exists_family'
  fixed-limit: '(TopologyByExample.LayeredPairs.spec (TopologyByExample.StoneCechRemainder) (TopologyByExample.BinaryTree) false).2.2'
  continuum: 'TopologyByExample.LayeredPairs.mk_small'
example: 'the space of orbits of a layered pairing with the finite binary sequences as labels on a dense subspace of cardinality $\mathfrak c$ of the remainder $\beta\mathbb N\setminus\mathbb N$'
example_name: 'the space of orbits of a layered pairing with the finite binary sequences as labels on a dense subspace of cardinality $\mathfrak c$ of the remainder $\beta\mathbb N\setminus\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredPairSpaces
forms:
  subject: 'the space of orbits of a layered pairing over a space that is not ccc of cardinality $\mathfrak c$, with a separative order of the labels that has no maximal element'
---
## Definition

Take the [space of orbits](../../families/layered-pairs/index.md) $X_{\sigma,\ell}$ for a space $X$, a partially ordered set $P$ and a [layered pairing](../../glossary/layered-pairing.md) $(\sigma,\ell)$ as follows.

Let $K$ be the [remainder $\beta\mathbb N\setminus\mathbb N$](../stone-cech-remainder/index.md). There are [a dense subspace $X$ of $K$ with $\mathfrak c$ points and a layered pairing $(\sigma,\ell)$ of $X$](../../theorems/layered-pairing-dense-subspaces.md) with labels in $P$ that has the following property. Some point $x\in X$ is in the closure of a set $A\subseteq X$ but not in the closure of a countable subset of $A$, all points of $A\cup\{x\}$ are fixed by $\sigma$, and their label is the least element of $P$. The conditions of the existence theorem [hold for $K$](../../theorems/spaces-with-many-ultrafilter-limits.md).

The space $K$ [does not satisfy the countable chain condition](../stone-cech-remainder/countable-chain-condition.md), so it has an uncountable family of disjoint nonempty open subsets. Their intersections with the dense subspace $X$ are disjoint nonempty open subsets of $X$. The space $X$ is a regular Hausdorff space without isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ consists of the finite sequences of $0$s and $1$s, ordered by extension. The empty sequence is the least element. The order [is separative and has no maximal element](../../glossary/layered-topology.md).

## Description

The space is a [strongly connected](../../families/layered-pairs/values/strongly-connected.md) [Hausdorff](../../families/layered-pairs/values/t2.md) space with $\mathfrak c$ points. It is [countably compact](../../families/layered-pairs/values/countably-compact.md), but its compact subsets are [finite](../../families/layered-pairs/values/anticompact.md). It is [semiregular](../../families/layered-pairs/values/semiregular.md), but it is [the union of countably many nowhere dense sets](../../families/layered-pairs/values/meagre.md), and it does [not satisfy the countable chain condition](../../families/layered-pairs/values/not-countable-chain-condition.md).
