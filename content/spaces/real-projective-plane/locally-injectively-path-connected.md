---
value: true
status: lean
lean: TopologyByExample.RealProjectivePlane.locallyInjectivelyPathConnectedSpace
---
Let $q : S^2 \to \mathbb{R}P^2$ be the
[antipodal quotient map](results/sphere-quotient.md) from the unit sphere $S^2$.
This map is open: for any open set $V \subseteq S^2$, the preimage
$q^{-1}(q(V)) = V \cup (-V)$ is open in $S^2$.

Let $U$ be an open neighbourhood of a point $q(x) \in \mathbb{R}P^2$, where
$x \in S^2$. Since $S^2$ is Hausdorff and $x \ne -x$, choose disjoint open sets
$A, B \subseteq S^2$ with $x \in A$ and $-x \in B$. By
[local injective path connectedness of the sphere](../sphere/locally-injectively-path-connected.md),
there is an injectively path connected open neighbourhood $V$ of $x$ in $S^2$ contained in
$A \cap (-B) \cap q^{-1}(U)$. Then $V$ contains no antipodal pair, since
$V \subseteq A$ and $-V \subseteq B$, so $q$ is injective on $V$. Because $q$ is
open, $q(V)$ is an open neighbourhood of $q(x)$ contained in $U$. For any two
distinct points of $q(V)$, composing an arc in $V$ joining their unique
preimages with the continuous injection $q|_V$ produces an arc in $q(V)$ joining
them. Thus $q(V)$ is injectively path connected. $\blacksquare$
