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

The **countable bouquet of circles** is the quotient space $X$ obtained from the real line by
identifying all the integers with each other (and no other points), with the quotient topology.
Write $*$ for the point of $X$ that the integers become.

Each interval $[n, n+1]$ is mapped onto a loop at $*$, and two of these loops meet only at $*$.

## Description

The countable bouquet of circles is [T₁](t1.md), [perfectly normal](perfectly-normal.md),
[σ-compact](sigma-compact.md) and [separable](separable.md), [path connected](path-connected.md)
and [locally injectively path connected](locally-injectively-path-connected.md) (hence
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)),
and [a Baire space](baire.md). But it is
[not first countable](first-countable.md); in particular
[it is not homeomorphic to the Hawaiian earring](results/not-earring.md).
