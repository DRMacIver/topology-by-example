---
name: 'Connected sum of the complex projective plane with $S^1\times S^3$'
aliases: ['$\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWConnectedSum.Projective.nonempty}
lean:
  type: TopologyByExample.CWConnectedSum.Projective.M
  module: TopologyByExample.Spaces.CWConnectedSum
forms:
  subject: 'the connected sum of the complex projective plane with $S^1\times S^3$'
---
## Definition

Let $P$ be the [complex projective plane](../complex-projective-plane/index.md)
and $Q$ the product of the [circle](../circle/index.md) and the
[three-sphere](../three-sphere/index.md). Their lower skeleta are the
line at infinity $A=\mathbb{CP}^1$ and the two axes
$$
B=(S^1\times\{s_3\})\cup(\{s_1\}\times S^3),
$$
where $s_i$ is the south pole of $S^i$.

Use the maximum norm for the closed unit disks $D^k=[-1,1]^k$.
Choose characteristic maps $\varphi:D^4\to P$ and $\psi:D^4\to Q$
of the open four-cells. Thus each interior maps homeomorphically
onto the complement of the corresponding lower skeleton, and each
boundary maps into that skeleton. For $\varphi$ one can use the
[projective disk map](../complex-projective-plane/cw-complex.md)
after a radial change from the maximum norm to the Euclidean norm.
Take $\psi$ to be the product of the two quotient maps
$D^i\to S^i$ collapsing $\partial D^i$ to $s_i$ for $i=1,3$.

Put $x=\varphi(0)$ and $y=\psi(0)$. For $u\in\partial D^4$ and
$t\in[0,1]$ set
$$
c(u,t)=(\varphi(tu),\psi((1-t)u)).
$$
Give the following union the subspace topology of $P\times Q$.
$$
M=(A\times\{y\})\cup(\{x\}\times B)
  \cup c(\partial D^4\times[0,1]).
$$
The middle cross-section $t=1/2$ joins the two summands along the
boundaries of their half-radius disks, matching points of equal direction.

## Description

The connected sum $M$ is a [compact](compact.md)
[connected](connected.md) [homogeneous](homogeneous.md)
[four-manifold](results/charts.md). It has a
[seven-cell decomposition](cw-complex.md) and
[infinite cyclic fundamental group](results/fundamental-group.md).
Rotation on a circle retract gives a
[self-map without a fixed point](fixed-point-property.md).
[Every homeomorphism fixes a point](homeomorphism-fixed-point-property.md).
The reason is visible in [homology](results/homology.md).
There are five nonzero integral groups, each infinite cyclic, so
each homeomorphism has odd Lefschetz number.
