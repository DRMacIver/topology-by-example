---
name: 'Connected sum of the quaternionic projective plane with $S^3\times S^5$'
aliases: ['$\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWConnectedSum.Quaternionic.nonempty}
lean:
  type: TopologyByExample.CWConnectedSum.Quaternionic.M
  module: TopologyByExample.Spaces.CWQuaternionSum
forms:
  subject: 'the connected sum of the quaternionic projective plane with $S^3\times S^5$'
---
## Definition

Let $P$ be the [quaternionic projective plane](../quaternionic-projective-plane/index.md)
and $Q=S^3\times S^5$. Write $A$ for the
[line at infinity](../quaternionic-projective-plane/results/line.md)
in $P$ and
$$
B=(S^3\times\{s_5\})\cup(\{s_3\}\times S^5)
$$
for the coordinate spheres in $Q$, where $s_i$ is the south pole of $S^i$.

Use maximum-norm disks $D^j=[-1,1]^j$.
Take the [characteristic map](../quaternionic-projective-plane/cw-complex.md)
$\varphi:D^8\to P$ of the eight-cell and the map
$\psi:D^8=D^3\times D^5\to Q$ given by the product of the two
maps $D^i\to S^i$ collapsing the boundary to $s_i$ and mapping
the interior homeomorphically onto its complement.
Put $x=\varphi(0)$ and $y=\psi(0)$.

For $u\in\partial D^8$ and $0\le t\le1$ set
$c(u,t)=(\varphi(tu),\psi((1-t)u))$.
Take the subspace of $P\times Q$ given by
$$
M=(A\times\{y\})\cup(\{x\}\times B)\cup c(\partial D^8\times[0,1]).
$$
At $t=1/2$ the two half-radius disk boundaries meet by matching
points in the same direction.

## Description

This [compact](compact.md), [simply connected](simply-connected.md)
[eight-manifold](results/charts.md) has a [seven-cell structure](cw-complex.md).
It is [homogeneous](homogeneous.md), and
[every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
Yet the [three-sphere retract](results/retract.md) gives a continuous
[self-map without fixed points](fixed-point-property.md).
