---
name: Pentagon-heptagon small cover
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PolygonCover.nonempty}
lean:
  type: TopologyByExample.PolygonCover.Space
  module: TopologyByExample.Spaces.PolygonCover.Properties
forms:
  subject: the pentagon-heptagon small cover
---
## Definition

Let $\Gamma$ be the graph with cycles $(0,1,2,3,4)$ and
$(5,6,7,8,9,10,11)$ and all edges between the two cycles.
Label the vertices by vectors $\lambda_i\in\mathbb F_2^4$.
In order from $0$ to $11$ these are
$$
1000,\quad 0100,\quad 1100,\quad 1010,\quad 0101,\qquad
0010,\quad 0001,\quad 0010,\quad 1001,\quad 1110,\quad
1001,\quad 1011.
$$

Let $K$ consist of the points $x\in[-1,1]^{12}$ for which the
directions $i$ with $|x_i|<1$ are pairwise adjacent in $\Gamma$.
The group $G$ of sign changes $g$ satisfying
$\sum_{i:g_i=-1}\lambda_i=0$ acts on $K$ by coordinatewise
multiplication. The **pentagon-heptagon small cover** is
$X=K/G$ with the quotient topology.

## Description

The space $X$ is a [compact](compact.md),
[path connected](path-connected.md),
[aspherical](aspherical.md) [four-manifold](locally-n-euclidean.md).
Its [Euler characteristic](euler-characteristic-zero.md) is three.
Its [first integral homology](results/torsion.md) has torsion,
and its [second rational homology](results/rational-homology.md)
has dimension two.

[Every continuous self-map has a fixed point](fixed-point-property.md).
Two pairs of commuting loops detect the trace in degree two,
and the [relations among the edge loops](results/edge-loops.md)
force a parity restriction on that trace.
