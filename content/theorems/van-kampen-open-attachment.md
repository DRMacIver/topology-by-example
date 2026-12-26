---
name: Adding a simply connected open set along a simply connected overlap
kind: general
concerns: {properties: [path-connected, simply-connected]}
status: lean
lean: TopologyByExample.VanKampen.inclusion_bijective
---
## Statement

Suppose $U,V$ are open in $X$ and $U\cup V=X$.
Assume $U$ is path connected, and $V$ and $U\cap V$ are
[simply connected](../properties/simply-connected.md).
Then for every $x\in U$ the inclusion induces an isomorphism
$\pi_1(U,x)\to\pi_1(X,x)$.

## Proof

At a point $r$ of the intersection,
[Seifert–van Kampen](seifert-van-kampen.md) identifies this
map with the canonical map from $\pi_1(U,r)$ to the pushout
of $\pi_1(U,r)$ and the trivial group over the trivial group.
The latter adds no generators or relations, so the map is an
isomorphism. A path from $r$ to $x$ in $U$ changes basepoint by
conjugation in both groups. Inclusion commutes with this change,
so it induces an isomorphism at $x$ as well. $\blacksquare$
