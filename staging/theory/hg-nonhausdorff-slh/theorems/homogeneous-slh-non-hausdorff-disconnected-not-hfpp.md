---
name: "Disconnected homogeneous non-Hausdorff strongly locally homogeneous spaces lack the homeomorphism fixed-point property"
kind: implication
hypotheses: [homogeneous, t1, strongly-locally-homogeneous, ~t2, ~connected]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HomeoGroups.NonHausdorff.not_homeomorphismFixedPointProperty
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md), [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) [$T_1$](../properties/t1.md) space that is not [Hausdorff](../properties/t2.md). If $X$ is not [connected](../properties/connected.md), some homeomorphism of $X$ has no fixed point: $X$ does not have the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Call points $x$ and $y$ *inseparable*, $x \sim y$, when every neighbourhood of $x$ meets every neighbourhood of $y$; homeomorphisms preserve $\sim$. Fix $x$. For $z \neq x$, strong local homogeneity inside the open set $X \setminus \{x\}$ gives an open $U \ni z$ such that any two points of $U$ are exchanged by a homeomorphism fixing $x$. Such homeomorphisms preserve $\sim x$, so either every point of $U$ is inseparable from $x$ or none is. Hence $O_x = \{z \neq x : z \sim x\}$ is open.

The relation $\sim$ is transitive. Let $x \sim y \sim z$ with $y \neq z$, and let $U \ni x$, $V \ni z$ be open. Since $O_z$ is an open neighbourhood of $y$ and $y \sim x$, some $w \in O_z$ lies in $U$; as $w \sim z$, $U$ meets $V$.

Some pair of distinct points is inseparable, since $X$ is not Hausdorff, and by homogeneity every point $x$ has a partner $y \neq x$ with $y \sim x$. The class of $x$ is then $O_x \cup O_y$, which is open, so the classes form a partition of $X$ into open, hence also closed, sets.

If $y, y' \neq x$ are both inseparable from $x$, some homeomorphism fixing $x$ maps $y$ to $y'$: take open neighbourhoods $V \ni y$ and $U \ni y'$ avoiding $x$ as above; since $y \sim y'$ they share a point $w$, and composing a homeomorphism fixing $x$ that maps $y$ to $w$ with one that maps $w$ to $y'$ gives the required map.

If all points were inseparable, any two nonempty open sets would meet and $X$ would be connected; so there are at least two classes. Choose a permutation $\tau$ of the set of classes without fixed points, which exists because there are at least two classes. For each class $C$ choose a point $r_C \in C$ and, by homogeneity, a homeomorphism $g_C$ with $g_C(r_C) = r_{\tau(C)}$; it maps $C$ onto $\tau(C)$. The map $f$ equal to $g_C$ on each class $C$ is a bijection, with inverse equal to $g_C^{-1}$ on $\tau(C)$, and $f$ and its inverse are continuous because the classes are open. Since $f$ maps every class onto a different class, it has no fixed point. $\blacksquare$
