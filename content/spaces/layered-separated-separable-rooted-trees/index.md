---
name: 'Layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative order that has a least element and no maximal one'
aliases: []
family: layered-topologies
hypothesis: [least, minimal, no-maximal, separative, branching, ccc, countable-pi-weight, not-countably-tight, totally-separated, continuum]
order: 1
witness: {X: 'TopologyByExample.LayerBases.SmallBase TopologyByExample.LayerBases.CantorAbsolute', P: 'TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree', ℓ: 'TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)'}
witness_proofs:
  least: 'TopologyByExample.Hanging.fork_least'
  minimal: 'TopologyByExample.Hanging.exists_isMin'
  separative: 'TopologyByExample.Hanging.fork_separative TopologyByExample.BinaryTree.separative'
  branching: 'TopologyByExample.Hanging.exists_branching'
  ccc: 'TopologyByExample.LayerBases.SmallBase.ccc TopologyByExample.LayerBases.CantorAbsolute TopologyByExample.LayerBases.CountableChain.out'
  countable-pi-weight: 'TopologyByExample.LayerBases.SmallBase.countablePiWeight TopologyByExample.LayerBases.CantorAbsolute'
  not-countably-tight: 'TopologyByExample.LayerBases.SmallBase.not_countablyTight TopologyByExample.LayerBases.CantorAbsolute'
  totally-separated: 'TopologyByExample.LayerBases.SmallBase.totallySeparated TopologyByExample.LayerBases.CantorAbsolute'
  continuum: 'TopologyByExample.LayerBases.SmallBase.mk_eq TopologyByExample.LayerBases.CantorAbsolute'
example: 'a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it'
example_name: 'the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: 'the layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative order that has a least element and no maximal one'
---
## Definition

Take the [layered topology](../../families/layered-topologies/index.md) $X_\ell$ for a space $X$, a partially ordered set $P$ and a spread function $\ell:X\to P$ as follows.

Let $K$ be the [absolute](../../operators/iliadis-absolute.md) of the [Cantor set](../cantor-set/index.md), a compact Hausdorff extremally disconnected space of weight at most $\mathfrak c$ without isolated points. Its points are pairs $(x,u)$, where $x$ is a point of the Cantor set and $u$ is an ultrafilter of regular open sets that contains every regular open neighbourhood of $x$. Every nonempty open subset of $K$ contains, for some nonempty regular open set $A$ of the Cantor set, the set of all $(x,u)$ with $A\in u$. This contains the inverse image of each clopen set $V\subseteq A$, since $V\in u$ if $x\in V$. So the inverse images in $K$ of the nonempty basic clopen subsets of the Cantor set form a countable $\pi$-base of $K$.

[A dense subspace $X\subseteq K$ of cardinality $\mathfrak c$](../../theorems/spread-functions-dense-subspaces.md) has a function $\ell_0:X\to\mathbb Z$ such that every infinite subset of $X$ has accumulation points in $X$ with every value, and it is not countably tight. Clopen sets of $K$ separate the points of $X$. The traces on $X$ of the members of the countable $\pi$-base of $K$ form a countable $\pi$-base of $X$.

The space $X$ is Tychonoff and has no isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ consists of a least element and of two copies of the set of finite sequences of $0$s and $1$s, ordered by extension. Elements of different copies are incomparable. Incomparable elements of $P$ are incompatible, since the elements below a given one form a chain. In particular the least element lies below two incompatible elements. The order is separative. Let $p\not\le q$. If $p$ and $q$ are incomparable, they are incompatible. Otherwise $q<p$. If $q$ is the least element, then $q$ lies below the copy that does not contain $p$, and the elements of this copy are incompatible with $p$. If $q$ is a sequence, then $p$ is a proper extension of it, and extending $q$ by the other digit gives an element that is incompatible with $p$. There is no maximal element.

Let $\ell$ be the composition of $\ell_0$ with a surjection of $\mathbb Z$ onto $P$.
