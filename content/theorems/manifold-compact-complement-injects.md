---
name: Removing a compact subset of one Euclidean chart
kind: general
concerns: {properties: [topological-manifold, t2, compact]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.complement_injective
---
## Statement

Let $X$ be Hausdorff and let $K$ be a compact subset of an open set
$U\subseteq X$ homeomorphic to $\mathbb R^d$, where $d\ge 2$.
For any field $F$ the inclusion of $X\setminus K$ into $X$ induces
an injection on $H_j(-;F)$ whenever $j\ge d$.

## Proof

We first show $H_j(U\setminus K;F)=0$ for $j\ge d$. In Euclidean
coordinates the complement of a nonempty compact convex set retracts
radially onto a sufficiently large sphere centred at a point of the
set. The empty set has contractible complement. The same vanishing
holds on the complement of any finite union of compact convex sets,
by induction. Indeed, for a union $A\cup B$ with $B$ the last convex
set, apply Mayer–Vietoris to the complements of $A,B$. Their union
is the complement of $A\cap B$, itself a union of fewer compact
convex sets, so the degree $j+1$ term of the union vanishes as well.

Now the support of a cycle in $U\setminus K$ is compact. Cover $K$
by finitely many closed balls disjoint from the support. The cycle
bounds on the complement of the balls, hence on $U\setminus K$.

For the cover of $X$ by $U$ and $X\setminus K$ the degree $j$ term
of the intersection therefore vanishes. Exactness gives the claimed
injection. $\blacksquare$
