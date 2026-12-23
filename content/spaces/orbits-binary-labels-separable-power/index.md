---
name: 'Space of orbits of a layered pairing over a space with a countable $\pi$-base of cardinality $2^{\mathfrak c}$, with a separative order of the labels that has no maximal element'
aliases: []
family: layered-pairs
hypothesis: [no-maximal, separative, countable-pi-weight, fixed-limit, power]
order: 4
witness: {X: 'TopologyByExample.LayeredPairs.Base (TopologyByExample.LayerBases.CantorAbsolute) (TopologyByExample.BinaryTree) true', P: 'TopologyByExample.BinaryTree', R: 'TopologyByExample.LayeredPairs.pairing (TopologyByExample.LayerBases.CantorAbsolute) (TopologyByExample.BinaryTree) true'}
witness_proofs:
  separative: 'TopologyByExample.BinaryTree.separative'
  fixed-limit: '(TopologyByExample.LayeredPairs.spec (TopologyByExample.LayerBases.CantorAbsolute) (TopologyByExample.BinaryTree) true).2.2'
  power: 'TopologyByExample.LayeredPairs.mk_large'
example: 'the space of orbits of a layered pairing with the finite binary sequences as labels on a dense subspace of cardinality $2^{\mathfrak c}$ of the absolute of the Cantor set'
example_name: 'the space of orbits of a layered pairing with the finite binary sequences as labels on a dense subspace of cardinality $2^{\mathfrak c}$ of the absolute of the Cantor set'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredPairSpaces
forms:
  subject: 'the space of orbits of a layered pairing over a space with a countable $\pi$-base of cardinality $2^{\mathfrak c}$, with a separative order of the labels that has no maximal element'
---
## Definition

Take the [space of orbits](../../families/layered-pairs/index.md) $X_{\sigma,\ell}$ for a space $X$, a partially ordered set $P$ and a [layered pairing](../../glossary/layered-pairing.md) $(\sigma,\ell)$ as follows.

Let $K$ be the [absolute](../../operators/iliadis-absolute.md) of the Cantor set. There are [a dense subspace $X$ of $K$ with $2^{\mathfrak c}$ points and a layered pairing $(\sigma,\ell)$ of $X$](../../theorems/layered-pairing-dense-subspaces.md) with labels in $P$ that has the following property. Some point $x\in X$ is in the closure of a set $A\subseteq X$ but not in the closure of a countable subset of $A$, all points of $A\cup\{x\}$ are fixed by $\sigma$, and their label is the least element of $P$. The conditions of the existence theorem [hold for $K$](../../theorems/spaces-with-many-ultrafilter-limits.md).

The absolute $K$ has a countable $\pi$-base. It consists of the preimages of the nonempty sets in a countable base of the Cantor set, because every nonempty open subset of $K$ [contains the preimage of a nonempty open set](../paired-cantor-absolute/index.md). The traces of the elements of a $\pi$-base on a dense subspace form a $\pi$-base. So the subspace $X$ has a countable $\pi$-base. The space $X$ is a regular Hausdorff space without isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ consists of the finite sequences of $0$s and $1$s, ordered by extension. The empty sequence is the least element. The order [is separative and has no maximal element](../../glossary/layered-topology.md).

## Description

The space is a [strongly connected](../../families/layered-pairs/values/strongly-connected.md) [Hausdorff](../../families/layered-pairs/values/t2.md) space with $2^{\mathfrak c}$ points. It is [countably compact](../../families/layered-pairs/values/countably-compact.md), but its compact subsets are [finite](../../families/layered-pairs/values/anticompact.md). It is [separable](../../families/layered-pairs/values/separable.md) and [semiregular](../../families/layered-pairs/values/semiregular.md), but it is [the union of countably many nowhere dense sets](../../families/layered-pairs/values/meagre.md).
