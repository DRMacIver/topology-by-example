---
name: 'Layered topology over a nonseparable ccc totally separated space of cardinality $\mathfrak c$, for an order that is not separative and has a least element and no maximal one'
aliases: []
family: layered-topologies
hypothesis: [least, minimal, no-maximal, not-separative, branching, ccc, nonseparable, not-countably-tight, totally-separated, continuum]
order: 5
witness: {X: 'TopologyByExample.LayerBases.SmallBase TopologyByExample.MeasureAlgebraStoneSpace.Space', P: 'TopologyByExample.Hanging TopologyByExample.Fork ℕ', ℓ: 'TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.MeasureAlgebraStoneSpace.Space (TopologyByExample.Hanging TopologyByExample.Fork ℕ)'}
witness_proofs:
  least: 'TopologyByExample.Hanging.fork_least'
  minimal: 'TopologyByExample.Hanging.exists_isMin'
  not-separative: 'TopologyByExample.Hanging.not_separative'
  branching: 'TopologyByExample.Hanging.exists_branching'
  ccc: 'TopologyByExample.LayerBases.SmallBase.ccc TopologyByExample.MeasureAlgebraStoneSpace.Space TopologyByExample.LayerBases.CountableChain.out'
  nonseparable: 'TopologyByExample.LayerBases.SmallBase.not_separable TopologyByExample.MeasureAlgebraStoneSpace.Space TopologyByExample.MeasureAlgebraStoneSpace.not_separableSpace'
  not-countably-tight: 'TopologyByExample.LayerBases.SmallBase.not_countablyTight TopologyByExample.MeasureAlgebraStoneSpace.Space'
  totally-separated: 'TopologyByExample.LayerBases.SmallBase.totallySeparated TopologyByExample.MeasureAlgebraStoneSpace.Space'
  continuum: 'TopologyByExample.LayerBases.SmallBase.mk_eq TopologyByExample.MeasureAlgebraStoneSpace.Space'
example: 'a dense subspace of the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two copies of $\mathbb N$ above it'
example_name: 'the layered topology over a dense subspace of the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two copies of $\mathbb N$ above it'
construction: base
lean:
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: 'the layered topology over a nonseparable ccc totally separated space of cardinality $\mathfrak c$, for an order that is not separative and has a least element and no maximal one'
---
## Definition

Take the [layered topology](../../families/layered-topologies/index.md) $X_\ell$ for a space $X$, a partially ordered set $P$ and a spread function $\ell:X\to P$ as follows.

Let $K$ be the [Stone space of the Lebesgue measure algebra](../measure-algebra-stone-space/index.md), a compact Hausdorff extremally disconnected space of weight at most $\mathfrak c$ without isolated points. [A dense subspace $X\subseteq K$ of cardinality $\mathfrak c$](../../theorems/spread-functions-dense-subspaces.md) has a function $\ell_0:X\to\mathbb Z$ such that every infinite subset of $X$ has accumulation points in $X$ with every value, and it is not countably tight. Clopen sets of $K$ separate the points of $X$. The space $K$ satisfies the countable chain condition, and so does its dense subspace $X$. A countable dense subset of $X$ would be dense in $K$, but $K$ is [not separable](../measure-algebra-stone-space/separable.md). So $X$ is not separable.

The space $X$ is Tychonoff and has no isolated points, since it is a dense subspace of a compact Hausdorff space without isolated points.

The set $P$ consists of a least element and of two copies of $\mathbb N$ with the usual order. Elements of different copies are incompatible. The order is not separative, since $1\not\le0$ in the first copy but every element above $0$ is compatible with $1$. There is no maximal element.

Let $\ell$ be the composition of $\ell_0$ with a surjection of $\mathbb Z$ onto $P$.
