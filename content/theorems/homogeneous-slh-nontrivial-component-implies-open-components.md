---
name: Open components from strong local homogeneity
kind: implication
hypotheses: [homogeneous, t0, strongly-locally-homogeneous, ~totally-disconnected]
conclusion: open-components
status: lean
lean: TopologyByExample.HomeoGroups.openComponents_of_homogeneous_slh
---
## Statement

Suppose a [homogeneous](../properties/homogeneous.md),
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_0$](../properties/t0.md) space is
[not totally disconnected](../properties/totally-disconnected.md).
Then its [components are open](../properties/open-components.md).

## Proof

Choose distinct points $x,y$ in the same component $C$. By $T_0$, after
interchanging the labels if necessary, there is an open neighbourhood of
$x$ missing $y$. Inside it choose a basic neighbourhood $V$ of $x$ on
which the homeomorphisms fixing the exterior act transitively. Each such
homeomorphism fixes $y$, so preserves $C$. Thus $V\subseteq C$.

Given any point $z$ of the space, take a homeomorphism carrying $x$ to
$z$. The image of $V$ is an open neighbourhood of $z$ contained in its
component. $\blacksquare$
