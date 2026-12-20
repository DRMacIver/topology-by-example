---
name: Layered rigid squares for the integers times S₃ with a fixed vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LayeredSquares.Space (TopologyByExample.Cayley.Cyclic × TopologyByExample.Cayley.Triangle) 1
  module: TopologyByExample.Spaces.LayeredExamples
forms:
  subject: the layered rigid squares for the integers times S₃ with a fixed vertex
---
## Definition

Take $G=\mathbb Z\times S_3$, written multiplicatively.
Use the vertices $(i,g)$ with $i\in\mathbb N$ and $g\in G$.
For each $i$ these vertices form a *layer*, a copy of $G$.
Adjoin a further vertex $o$ forming a layer on its own.
Denote the vertex set by $V$ and the layer of $x$ by $L(x)$.
Take one directed edge for every ordered pair of distinct vertices.
Give the edge from $x$ to $y$ the label
$$
(L(x),L(y),\delta(x,y)),\qquad
\delta(x,y)=\begin{cases}
 g^{-1}h & x=(i,g),\ y=(i,h),\\
 1 & \text{otherwise}.
\end{cases}
$$

Assign distinct heights $t\in(0,1]$ to the labels. Use a copy of the
[rigid square](../rigid-square/index.md) $K$ for each edge, identifying
$p(t)=(0,t)$ with the source and $p(0)$ with the target. Use a compatible
metric on $K$ and an embedding $q$ of $K$ into the Hilbert cube.

For a point $x$ of this edge put
$$
u=\frac{d(x,p(t))}{d(x,p(t))+d(x,p(0))},\qquad w=\min(u,1-u).
$$
Give the network the topology induced by the following three coordinates.

* In $[0,1]^V$ with the uniform topology, put $1-u$ at the source
  and $u$ at the target, with all other entries zero.
* In the uniform cube on the edge set put $w$ at this edge and zero elsewhere.
* In the Hilbert cube with its product topology use $wq(x)$.

At a vertex only its own vertex coordinate is nonzero, with value one.

## Description

The network is [connected](connected.md) and [metrizable](metrizable.md).
Its [homeomorphism group](finite-homeomorphism-group.md)
is the countable power $G^{\mathbb N}$.
