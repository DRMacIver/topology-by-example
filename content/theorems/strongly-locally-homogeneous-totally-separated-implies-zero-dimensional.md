---
name: Totally separated strongly locally homogeneous spaces are zero-dimensional
kind: implication
hypotheses: [strongly-locally-homogeneous, totally-separated]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.HomeoGroups.slh_totallySeparated_zeroDimensional
---
## Statement

Every [totally separated](../properties/totally-separated.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Given a point $x$ in an open set $W$, choose an open neighbourhood
$U\subseteq W$ of $x$ on which the homeomorphisms fixing every point
outside $U$ act transitively. If $U=\{x\}$, it is already clopen since
the space is [Hausdorff](totally-separated-implies-t2.md).

Otherwise choose $y\in U$ distinct from $x$ and such a homeomorphism $h$
taking $x$ to $y$. Let $A$ be a clopen set containing $x$ and missing $y$.
Then $A\cap h^{-1}(X\setminus A)$ is a clopen neighbourhood of $x$.
Every point of this intersection is moved by $h$, so the intersection
lies in $U$ and hence in $W$. $\blacksquare$
