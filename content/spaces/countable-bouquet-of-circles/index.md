---
name: "Countable bouquet of circles"
aliases: [countable wedge of circles, rose with countably many petals]
cross_ids:
  pi-base: S000139
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CountableBouquet"
  module: TopologyByExample.Spaces.CountableBouquetOfCircles
forms:
  subject: the countable bouquet of circles
---
## Definition

The **countable bouquet of circles** is the quotient space $X = \mathbb{R}/\mathbb{Z}$ obtained
from the real line by identifying all the integers with each other (and no other points), with
the quotient topology. Here $\mathbb{R}/\mathbb{Z}$ means this collapse of the set $\mathbb{Z}$ to a
single point $*$, not the quotient group.

Each interval $[n, n+1]$ becomes a circle in $X$, and these circles meet only at $*$.

## Description

The countable bouquet of circles is [T₁](t1.md), [perfectly normal](perfectly-normal.md),
[σ-compact](sigma-compact.md) and [separable](separable.md), [path connected](path-connected.md)
and [locally path connected](locally-path-connected.md), and [a Baire space](baire.md). But
[the point $*$ has no countable neighbourhood base](first-countable.md), so the space is not
first countable; in particular
[it is not homeomorphic to the Hawaiian earring](results/not-earring.md).
