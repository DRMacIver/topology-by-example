---
name: Dense arcless comb
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ArclessComb.DenseComb
  module: TopologyByExample.Spaces.ArclessComb
forms:
  subject: the dense arcless comb
---
## Definition

Let $K$ be the [iterated radial sine continuum](../arcless-hereditarily-decomposable-continuum/index.md)
and $C$ a [countable dispersion set](../arcless-hereditarily-decomposable-continuum/has-countable-dispersion-set.md) in $K$.
Choose $p\in K\setminus C$ and a countable dense subset $D$ of $K$ disjoint from $C$.
Such a set exists since $K$ is a nondegenerate connected compact metric space.
It has no isolated points, so by the Baire category theorem every nonempty open set
meets $K\setminus C$. Choose one such point in each nonempty member of a countable base.

The **dense arcless comb** is the subspace
$$
X=(K\times\{p\})\cup(D\times K)
$$
of $K^2$. The horizontal copy of $K$ is the spine and the vertical copies are the teeth.

## Description

The comb is [connected](connected.md) and [meagre in itself](second-category.md).
Although [every path is constant](totally-path-disconnected.md), the spine and
teeth are nondegenerate continua. A single [countable set](has-countable-dispersion-set.md)
disperses them all and leaves the entire comb totally disconnected.
