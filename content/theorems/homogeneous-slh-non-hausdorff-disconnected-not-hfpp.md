---
name: "Disconnected homogeneous non-Hausdorff strongly locally homogeneous $T_1$ spaces lack the homeomorphism fixed-point property"
kind: implication
hypotheses: [homogeneous, t1, strongly-locally-homogeneous, ~t2, ~connected]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.NonHausdorff.not_homeomorphismFixedPointProperty
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) [$T_1$](../properties/t1.md) space that is [not Hausdorff](../properties/t2.md). If $X$ is [not connected](../properties/connected.md), $X$ [fails the homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Call points $x$ and $y$ *inseparable*, $x \sim y$, when every neighbourhood of $x$ meets every neighbourhood of $y$. Homeomorphisms preserve $\sim$. Fix $x$. For $z \neq x$, strong local homogeneity inside the open set $X \setminus \{x\}$ gives an open $U \ni z$ avoiding $x$ such that homeomorphisms fixing the complement of $U$ act transitively on $U$. These maps fix $x$ and preserve inseparability from $x$, so either every point of $U$ is inseparable from $x$ or none is. Hence $O_x = \{z \neq x : z \sim x\}$ is open.

*The inseparability classes.* The relation $\sim$ is transitive. Let $x \sim y \sim z$ with $y \neq z$, and let $U \ni x$, $V \ni z$ be open. Since $O_z$ is an open neighbourhood of $y$ and $y \sim x$, some $w \in O_z$ lies in $U$. As $w \sim z$, $U$ meets $V$.

Some pair of distinct points is inseparable, since $X$ is not Hausdorff, and by homogeneity every point $x$ has a partner $y \neq x$ with $y \sim x$. The class of $x$ is then $O_x \cup O_y$, which is open, so the classes form a partition of $X$ into open, hence also closed, sets.

*Moving every class.* If all points were inseparable, any two nonempty open sets would meet and $X$ would be connected. Hence there are at least two classes. Choose a permutation $\tau$ of the set of classes without fixed points, using one cycle in the finite case. In the infinite case identify the set of classes with its product with $\{0,1\}$ and flip the second coordinate. For each class $C$ choose a point $r_C \in C$ and, by homogeneity, a homeomorphism $g_C$ with $g_C(r_C) = r_{\tau(C)}$. It maps $C$ onto $\tau(C)$. The map $f$ equal to $g_C$ on each class $C$ is a bijection, with inverse equal to $g_C^{-1}$ on $\tau(C)$, and $f$ and its inverse are continuous because the classes are open. Since $f$ maps every class onto a different class, it has no fixed point. $\blacksquare$
