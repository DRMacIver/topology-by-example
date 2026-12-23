---
name: 'Layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative zigzag order without maximal elements'
aliases: []
family: layered-topologies
hypothesis: [finitely-compatible, escaping, minimal, no-maximal, separative, branching, ccc, countable-pi-weight, not-countably-tight, totally-separated, continuum]
order: 2
witness: {X: 'TopologyByExample.LayerBases.SmallBase TopologyByExample.LayerBases.CantorAbsolute', P: 'TopologyByExample.Hanging TopologyByExample.Fence TopologyByExample.BinaryTree', ℓ: 'TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fence TopologyByExample.BinaryTree)'}
witness_proofs:
  finitely-compatible: 'TopologyByExample.Hanging.fence_finitely_compatible'
  escaping: 'TopologyByExample.Hanging.fence_escaping'
  minimal: 'TopologyByExample.Hanging.exists_isMin'
  separative: 'TopologyByExample.Hanging.fence_separative TopologyByExample.BinaryTree.separative'
  branching: 'TopologyByExample.Hanging.exists_branching'
  ccc: 'TopologyByExample.LayerBases.SmallBase.ccc TopologyByExample.LayerBases.CantorAbsolute TopologyByExample.LayerBases.CountableChain.out'
  countable-pi-weight: 'TopologyByExample.LayerBases.SmallBase.countablePiWeight TopologyByExample.LayerBases.CantorAbsolute'
  not-countably-tight: 'TopologyByExample.LayerBases.SmallBase.not_countablyTight TopologyByExample.LayerBases.CantorAbsolute'
  totally-separated: 'TopologyByExample.LayerBases.SmallBase.totallySeparated TopologyByExample.LayerBases.CantorAbsolute'
  continuum: 'TopologyByExample.LayerBases.SmallBase.mk_eq TopologyByExample.LayerBases.CantorAbsolute'
example: 'a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees'
example_name: 'the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a zigzag of binary trees'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: 'the layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative zigzag order without maximal elements'
---
## Definition

Take the [layered topology](../../families/layered-topologies/index.md) $X_\ell$ for a space $X$, a partially ordered set $P$ and a spread function $\ell:X\to P$ as follows.

Let $K$ be the [absolute](../../operators/iliadis-absolute.md) of the [Cantor set](../cantor-set/index.md), a compact Hausdorff extremally disconnected space of weight at most $\mathfrak c$ without isolated points. Its points are pairs $(x,u)$, where $x$ is a point of the Cantor set and $u$ is an ultrafilter of regular open sets that contains every regular open neighbourhood of $x$. Every nonempty open subset of $K$ contains, for some nonempty regular open set $A$ of the Cantor set, the set of all $(x,u)$ with $A\in u$. This contains the inverse image of each clopen set $V\subseteq A$, since $V\in u$ if $x\in V$. So the inverse images in $K$ of the nonempty basic clopen subsets of the Cantor set form a countable $\pi$-base of $K$.

[A dense subspace $X\subseteq K$ of cardinality $\mathfrak c$](../../theorems/spread-functions-dense-subspaces.md) has a function $\ell_0:X\to\mathbb Z$ such that every infinite subset of $X$ has accumulation points in $X$ with every value, and it is not countably tight. Clopen sets of $K$ separate the points of $X$. The traces on $X$ of the members of the countable $\pi$-base of $K$ form a countable $\pi$-base of $X$.

The space $X$ is Tychonoff and has no isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The minimal elements of $P$ are $d_n$ for $n\in\mathbb Z$. For each $n$ there is a copy $R_n$ of the set of finite sequences of $0$s and $1$s, ordered by extension. The elements of $R_n$ lie above $d_n$ and $d_{n+1}$ and are incomparable with the other minimal elements and with the elements of the other copies. So $d_n$ is compatible only with elements of $R_{n-1}$ and $R_n$ and with $d_{n-1},d_n,d_{n+1}$. Every element of $P$ lies above some $d_n$, and each element is compatible with only finitely many of them. As they are minimal, at most one of them lies above a given element. Any two elements of $P$ are joined by a chain of comparabilities, since $d_n$ and $d_{n+1}$ lie below $R_n$. Elements of different copies are incompatible, and so $d_n$ lies below two incompatible elements, one in $R_{n-1}$ and one in $R_n$.

The order is separative. Let $p\not\le q$.

- If $q=d_n$ and $p=d_m$ with $m\ne n$, then one of the two copies $R_{n-1}$ and $R_n$ above $d_n$ does not lie above $d_m$, and its elements are incompatible with $p$.
- If $q=d_n$ and $p\in R_i$, then one of the two copies above $d_n$ is different from $R_i$, and its elements are incompatible with $p$.
- If $q\in R_i$ and $p$ is a minimal element or belongs to another copy, then $p$ and $q$ are incompatible.
- If $p$ and $q$ are incomparable elements of $R_i$, they are incompatible. If they are comparable, then $p$ is a proper extension of $q$, and extending $q$ by the other digit gives an element that is incompatible with $p$.

Let $\ell$ be the composition of $\ell_0$ with a surjection of $\mathbb Z$ onto $P$.
