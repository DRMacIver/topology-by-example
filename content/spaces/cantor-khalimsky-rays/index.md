---
name: Khalimsky rays over a cofinite extension of Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorRays.Space
  module: TopologyByExample.Spaces.CantorRays
forms:
  subject: the space of Khalimsky rays over a cofinite extension of Cantor space
---
## Definition

Let $B$ be the
[countable cofinite layer extension](../../operators/countable-cofinite-layer.md)
of the [Cantor set](../cantor-set/index.md), and let $R$ be
the [Khalimsky ordinal ray](../khalimsky-omega-one-open/index.md).

Attach one copy of $R$ at its least point to each point of $B$.
On $B\times R$ a set is open if its trace on $B\times\{0\}$ is open
in $B$ and its trace on each $\{x\}\times R$ is open in $R$.
These conditions are preserved by arbitrary unions and finite intersections.

## Description

The [Cantor copy](contains-cantor-set.md) survives although every
continuous real-valued function is [constant](strongly-connected.md).
[Every point cuts](cut-point-space.md), including the attachment points.
