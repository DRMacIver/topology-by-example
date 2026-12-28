---
name: Three surfaces in the Golomb cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GolombTriangle.Space
  module: TopologyByExample.Spaces.GolombTriangle
forms:
  subject: the union of three surfaces in the Golomb cube
---
## Definition

Let $G$ be the [Golomb space](../golomb-space/index.md).
In $G^3$ take the three surfaces
$$
A=\{(x,y,z):x=y\},\qquad
B=\{(x,y,z):y=z\},\qquad
C=\{(x,y,z):x=2z\}.
$$
Give $X=A\cup B\cup C$ the subspace topology.

## Description

The three surfaces are closed. Indeed, $G$ is
[Hausdorff](../golomb-space/t2.md) and doubling is continuous.
For a basic progression of modulus $m$ about $2z$, the modulus is
coprime to $z$, so doubling takes the basic progression of the same
modulus about $z$ into the given one.

Each pair of surfaces meets at points whose coordinates are
multiples of any prescribed positive integer. This makes $X$
[anti-Urysohn](anti-urysohn.md). The three surfaces have no
common point, and the parts belonging to just one surface show
that $X$ is [not superconnected](superconnected.md).
