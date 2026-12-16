---
name: Sequential quotient of the Bernstein square
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequentialBernstein.Space
  module: TopologyByExample.Spaces.SequentialBernstein
forms:
  subject: the sequential quotient of the Bernstein square
---
## Definition

Let $B$ be [Bernstein’s connected set](../bernstein-connected-set/index.md),
and let $D$ be the infinite closed discrete subset used to form the
[collapsed Bernstein set](../collapsed-bernstein-set/index.md).
In $B\times B$, identify all the points of $D\times\{y\}$ for each
$y\in B$, giving the resulting set the quotient topology.
Write $q:B\to B/D$ for the collapse and $r(x,y)=(q(x),y)$ for this
quotient map. The images of the vertical copies $\{d\}\times B$ for
$d\in D$ coincide in a single copy of $B$, the **common line**.

## Description

The underlying set is the same as that of the
[ordinary product](../collapsed-bernstein-times-bernstein/index.md).
Its topology is finer, since the map $r$ is also continuous into
the product. It is strictly finer because the quotient is
[sequential](sequential.md) and the product is
[not sequential](../collapsed-bernstein-times-bernstein/sequential.md).
Even in this finer topology, [two successive passages to sequence
limits can reach more points than one](frechet-urysohn.md).
