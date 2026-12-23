---
name: 'Layered topology over a separable space with a dispersion point of cardinality $2^{\mathfrak c}$, for a separative order that has a least element and no maximal one'
aliases: []
family: layered-topologies
hypothesis: [least, minimal, no-maximal, separative, branching, ccc, countable-pi-weight, not-countably-tight, dispersion-point, power]
order: 10
witness: {X: 'TopologyByExample.LayerBases.Fan TopologyByExample.LayerBases.CantorAbsolute true', P: 'TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree', ℓ: 'TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute true (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)'}
witness_proofs:
  least: 'TopologyByExample.Hanging.fork_least'
  minimal: 'TopologyByExample.Hanging.exists_isMin'
  separative: 'TopologyByExample.Hanging.fork_separative TopologyByExample.BinaryTree.separative'
  branching: 'TopologyByExample.Hanging.exists_branching'
  ccc: 'TopologyByExample.LayerBases.Fan.ccc TopologyByExample.LayerBases.CantorAbsolute true'
  countable-pi-weight: 'TopologyByExample.LayerBases.Fan.countablePiWeight TopologyByExample.LayerBases.CantorAbsolute true'
  not-countably-tight: 'TopologyByExample.LayerBases.Fan.not_countablyTight TopologyByExample.LayerBases.CantorAbsolute true'
  dispersion-point: 'TopologyByExample.LayerBases.Fan.hasDispersionPoint TopologyByExample.LayerBases.CantorAbsolute true'
  power: 'TopologyByExample.LayerBases.Fan.mk_eq TopologyByExample.LayerBases.CantorAbsolute true'
example: 'a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it'
example_name: 'the layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: 'the layered topology over a separable space with a dispersion point of cardinality $2^{\mathfrak c}$, for a separative order that has a least element and no maximal one'
---
## Definition

Take the [layered topology](../../families/layered-topologies/index.md) $X_\ell$ for a space $X$, a partially ordered set $P$ and a spread function $\ell:X\to P$ as follows.

Let $K$ be the [absolute](../../operators/iliadis-absolute.md) of the [Cantor set](../cantor-set/index.md), a compact Hausdorff extremally disconnected space of weight at most $\mathfrak c$ without isolated points. Its points are pairs $(x,u)$, where $x$ is a point of the Cantor set and $u$ is an ultrafilter of regular open sets that contains every regular open neighbourhood of $x$. Every nonempty open subset of $K$ contains, for some nonempty regular open set $A$ of the Cantor set, the set of all $(x,u)$ with $A\in u$. This contains the inverse image of each clopen set $V\subseteq A$, since $V\in u$ if $x\in V$. So the inverse images in $K$ of the nonempty basic clopen subsets of the Cantor set form a countable $\pi$-base of $K$.

Let $T$ be the space $\beta[0,\infty)$ without one suitably chosen point of $\beta[0,\infty)\setminus[0,\infty)$. [A dense subspace $X$ of cardinality $2^{\mathfrak c}$ of the one-point compactification of $K\times T$](../../theorems/spread-functions-dispersion-points.md) contains the point at infinity as a dispersion point and at most one point of each fibre $\{k\}\times T$, and it has a
function $\ell_0:X\to\mathbb Z$ such that every infinite subset of $X$ has accumulation points in $X$ with every value. The space $X$ is not countably tight.

The sets $V\times W$, where $V$ is one of these inverse images and $W$ is a nonempty bounded interval in $[0,\infty)$ with rational endpoints, open in $[0,\infty)$, form a countable $\pi$-base of $K\times T$, because $[0,\infty)$ is open and dense in $T$. Their traces form a countable $\pi$-base of the dense subspace $X$.

The space $X$ is Tychonoff and has no isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ consists of a least element and of two copies of the set of finite sequences of $0$s and $1$s, ordered by extension. Elements of different copies are incomparable. Incomparable elements of $P$ are incompatible, since the elements below a given one form a chain. In particular the least element lies below two incompatible elements. The order is separative. Let $p\not\le q$. If $p$ and $q$ are incomparable, they are incompatible. Otherwise $q<p$. If $q$ is the least element, then $q$ lies below the copy that does not contain $p$, and the elements of this copy are incompatible with $p$. If $q$ is a sequence, then $p$ is a proper extension of it, and extending $q$ by the other digit gives an element that is incompatible with $p$. There is no maximal element.

Let $\ell$ be the composition of $\ell_0$ with a surjection of $\mathbb Z$ onto $P$.
