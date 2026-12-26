---
name: Small cover of the product of two pentagons
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OddCube.odd_nonempty}
lean:
  type: TopologyByExample.OddCube.Odd
  module: TopologyByExample.Spaces.SmallCover.Profiles
forms:
  subject: the small cover of the product of two pentagons
---
## Definition

Take the graph $\Gamma$ formed from two pentagons in the cyclic
orders $(0,2,9,1,3)$ and $(4,6,5,8,7)$ by adding every edge
between the pentagons. Give vertices $0,\ldots,9$, in numerical
order, the labels $c_v\in\mathbb F_2^4$ written below as binary
strings.
$$
1000,\ 0100,\ 0100,\ 1100,\ 0010,\ 0111,\ 0001,\ 0011,\ 1001,\ 1011.
$$
Let $Z_\Gamma\subseteq[-1,1]^{10}$ consist of those $x$ for
which the vertices $v$ with $|x_v|<1$ are pairwise adjacent.
Take $G$ to be the group of sign changes $g$ with
$\sum_{v:g_v=-1}c_v=0$. Give $V=Z_\Gamma/G$ the quotient topology.

## Description

This [homogeneous four-manifold](homogeneous.md) is
[compact](compact.md), [connected](connected.md) and
[aspherical](aspherical.md). Its [first Betti number is one](results/rational-homology.md),
but its [first integral homology has torsion](results/torsion.md).
Every [homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
A [quarter turn on a square](fixed-point-property.md) nevertheless
gives a continuous self-map without fixed points.
