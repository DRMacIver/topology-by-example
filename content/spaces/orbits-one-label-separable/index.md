---
name: 'Space of orbits of a layered pairing over a space with a countable $\pi$-base of cardinality $\mathfrak c$, with one label'
aliases: []
family: layered-pairs
hypothesis: [one-label, separative, countable-pi-weight, fixed-limit, continuum]
order: 1
witness: {X: 'TopologyByExample.LayeredPairs.Base (TopologyByExample.LayerBases.CantorAbsolute) (Unit) false', P: 'Unit', R: 'TopologyByExample.LayeredPairs.pairing (TopologyByExample.LayerBases.CantorAbsolute) (Unit) false'}
witness_proofs:
  separative: 'TopologyByExample.LayeredPairs.unit_separative'
  fixed-limit: '(TopologyByExample.LayeredPairs.spec (TopologyByExample.LayerBases.CantorAbsolute) (Unit) false).2.2'
  continuum: 'TopologyByExample.LayeredPairs.mk_small'
example: 'the space of orbits of a layered pairing with one label on a dense subspace of cardinality $\mathfrak c$ of the absolute of the Cantor set'
example_name: 'the space of orbits of a layered pairing with one label on a dense subspace of cardinality $\mathfrak c$ of the absolute of the Cantor set'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredPairSpaces
forms:
  subject: 'the space of orbits of a layered pairing over a space with a countable $\pi$-base of cardinality $\mathfrak c$, with one label'
---
## Definition

Take the [space of orbits](../../families/layered-pairs/index.md) $X_{\sigma,\ell}$ for a space $X$, a partially ordered set $P$ and a [layered pairing](../../glossary/layered-pairing.md) $(\sigma,\ell)$ as follows.

Let $K$ be the [absolute](../../operators/iliadis-absolute.md) of the Cantor set. There are [a dense subspace $X$ of $K$ with $\mathfrak c$ points and a layered pairing $(\sigma,\ell)$ of $X$](../../theorems/layered-pairing-dense-subspaces.md) with labels in $P$ that has the following property. Some point $x\in X$ is in the closure of a set $A\subseteq X$ but not in the closure of a countable subset of $A$, all points of $A\cup\{x\}$ are fixed by $\sigma$, and their label is the least element of $P$. The conditions of the existence theorem [hold for $K$](../../theorems/spaces-with-many-ultrafilter-limits.md).

The absolute $K$ has a countable $\pi$-base. It consists of the preimages of the nonempty sets in a countable base of the Cantor set, because every nonempty open subset of $K$ [contains the preimage of a nonempty open set](../paired-cantor-absolute/index.md). The traces of the elements of a $\pi$-base on a dense subspace form a $\pi$-base. So the subspace $X$ has a countable $\pi$-base. The space $X$ is a regular Hausdorff space without isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ has only one element.

## Description

The space is a [strongly connected](../../families/layered-pairs/values/strongly-connected.md) [Hausdorff](../../families/layered-pairs/values/t2.md) space with $\mathfrak c$ points. It is [countably compact](../../families/layered-pairs/values/countably-compact.md), but its compact subsets are [finite](../../families/layered-pairs/values/anticompact.md). It is [separable](../../families/layered-pairs/values/separable.md), [semiregular](../../families/layered-pairs/values/semiregular.md) and [of the second category](../../families/layered-pairs/values/second-category.md).
