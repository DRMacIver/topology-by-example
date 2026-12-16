---
name: Two open long rays joined at their long ends
aliases: ['Joined long rays']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.JoinedLongRays
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: the joined long rays
---
## Definition

Take two disjoint copies of the [open long ray](../open-long-ray/index.md)
$M$ and add one point $p$, the junction. A subset is open if its trace on
each ray is open and, whenever it contains $p$, it contains the tails
$(a,\rightarrow)$ on both rays for some $a\in M$.

These conditions hold for the empty set and the whole space. For a union
containing $p$ take a bound from any member containing $p$. For an
intersection of two open sets containing $p$ use the larger of their bounds.

## Description

The joined rays are [Hausdorff](t2.md), and
[every point is a cut point](cut-point-space.md). At the junction even
a [local $\pi$-base](countable-pi-character.md) must be uncountable,
because a countable collection of points on the rays has bounded heights.
