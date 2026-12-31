---
name: 'A compact connected pseudometric vanishes under a periodic abelian isometric action with finitely many orbits, all dense'
kind: general
concerns: {properties: [compact, connected, finitely-many-orbits, torsion-homeomorphism-group, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.HomeoGroups.AbelianOrbit.dist_eq_zero_of_periodic
---
## Statement

Let an abelian torsion group $G$ act by isometries on a
[compact](../properties/compact.md) [connected](../properties/connected.md)
pseudometric space $(Y,d)$. If there are only finitely many orbits
and each orbit is dense, then $d$ vanishes identically.

## Proof

Given $x\in Y$, give $G$ the pseudometric
$\delta(g,h)=d(gx,hx)$. Translation preserves $\delta$, so addition
and subtraction are uniformly continuous. Thus the Hausdorff
completion $B$ of $G$ is a topological abelian group. Write
$\varphi\colon G\to B$ for the canonical homomorphism.

There is a distance-preserving map $u\colon Y\to B$ with $u(gx)=\varphi(g)$.
Indeed, on the dense orbit this formula is well-defined and preserves
distances. Its unique continuous extension exists by completeness
and still preserves distances.
The image $u[Y]$ is compact and contains the dense subgroup
$\varphi[G]$, so $u$ is onto and $B$ is compact. For every $g\in G$
we have $u(gy)=\varphi(g)+u(y)$ first for $y$ in the dense orbit
and hence by continuity everywhere.

A continuous character $\chi\colon B\to\mathbb T$ takes values that
are roots of unity on $\varphi[G]$. The image under $\chi\circ u$ of
each orbit is therefore countable, as is the image of the whole
space. Since $Y$ is connected, that image is a singleton.
[Characters separate the points of a compact Hausdorff abelian group](compact-abelian-characters-separate.md),
so $B$ is a singleton. Hence $d$ vanishes. $\blacksquare$
