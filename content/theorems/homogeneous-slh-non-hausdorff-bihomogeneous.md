---
name: "Homogeneous non-Hausdorff strongly locally homogeneous $T_1$ spaces are bihomogeneous"
kind: implication
hypotheses: [homogeneous, t1, strongly-locally-homogeneous, ~t2]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.NonHausdorff.bihomogeneousSpace
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) [$T_1$](../properties/t1.md) space that is [not Hausdorff](../properties/t2.md). Then $X$ is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Call points $x$ and $y$ *inseparable*, $x \sim y$, when every neighbourhood of $x$ meets every neighbourhood of $y$. Homeomorphisms preserve $\sim$. Fix $x$. For $z \neq x$, strong local homogeneity inside the open set $X \setminus \{x\}$ gives an open $U \ni z$ avoiding $x$ such that homeomorphisms fixing the complement of $U$ act transitively on $U$. These maps fix $x$ and preserve inseparability from $x$, so either every point of $U$ is inseparable from $x$ or none is. Hence $O_x = \{z \neq x : z \sim x\}$ is open.

*The inseparability classes.* The relation $\sim$ is transitive. Let $x \sim y \sim z$ with $y \neq z$, and let $U \ni x$, $V \ni z$ be open. Since $O_z$ is an open neighbourhood of $y$ and $y \sim x$, some $w \in O_z$ lies in $U$. As $w \sim z$, $U$ meets $V$.

Some pair of distinct points is inseparable, since $X$ is not Hausdorff, and by homogeneity every point $x$ has a partner $y \neq x$ with $y \sim x$. The class of $x$ is then $O_x \cup O_y$, which is open, so the classes form a partition of $X$ into open, hence also closed, sets.

*Moving a point while fixing $x$.* If $y, y' \neq x$ are both inseparable from $x$, some homeomorphism fixing $x$ maps $y$ to $y'$. Take open neighbourhoods $V \ni y$ and $U \ni y'$ avoiding $x$ as above. Since $y \sim y'$ they share a point $w$, and composing a homeomorphism fixing $x$ that maps $y$ to $w$ with one that maps $w$ to $y'$ gives the required map.

*Interchanging two points.* Equal points are handled by the identity. Let $x \neq y$ and let $g$ be a homeomorphism with $g(x) = y$. If $x \sim y$, then $g(y) \sim y$ and $x \sim y$, with $g(y), x \neq y$, so a homeomorphism $k$ fixing $y$ maps $g(y)$ to $x$, and $k g$ interchanges $x$ and $y$. Otherwise the classes $A$ of $x$ and $B$ of $y$ are disjoint, open and closed, and $g(A) = B$. The map equal to $g$ on $A$, to $g^{-1}$ on $B$ and to the identity elsewhere is continuous, being continuous on each of the open sets $A$, $B$ and $X \setminus (A \cup B)$, and it is its own inverse. It interchanges $x$ and $y$. $\blacksquare$
