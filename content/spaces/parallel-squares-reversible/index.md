---
name: Parallel rigid squares in triples in both directions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ParallelSquares.Space TopologyByExample.ParallelSquares.twoWay 3 false
  module: TopologyByExample.Spaces.ParallelSquaresExamples
forms:
  subject: the parallel rigid squares in triples in both directions
---
## Definition

Take two vertices and countably infinitely many labels.
For each label take three parallel edges in each direction between the two vertices.
Assign distinct heights $t\in(0,1]$ to the labels. Use a copy of the
[rigid square](../rigid-square/index.md) $K$ for each edge, identifying
$p(t)=(0,t)$ with the source and $p(0)$ with the target. Use a compatible
metric on $K$ and an embedding $q$ of $K$ into the Hilbert cube.

For a point $x$ of this edge put
$$
u=\frac{d(x,p(t))}{d(x,p(t))+d(x,p(0))},\qquad w=\min(u,1-u).
$$
Give the network the topology induced by the following three coordinates.

* In the square $[0,1]^2$ with the uniform topology, put $1-u$ at the source
  and $u$ at the target.
* In the uniform cube on the edge set put $w$ at this edge and zero elsewhere.
* In the Hilbert cube with its product topology use $wq(x)$.

At a vertex only its own vertex coordinate is nonzero, with value one.

## Description

The network is [connected](connected.md) and [metrizable](metrizable.md).
It admits [uncountably many homeomorphisms](countable-homeomorphism-group.md)
but each [orbit is finite](torsion-homeomorphism-group.md).
