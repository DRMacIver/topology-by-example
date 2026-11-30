---
name: The quotient of the sphere by antipodal points
status: lean
lean: TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere
order: 1
---
## Statement

There is a quotient map $q$ from the [sphere](../../sphere/index.md) $S^2$ onto $\mathbb{R}P^2$
such that for $x, y \in S^2$, $q(x) = q(y)$ if and only if $x = y$ or $x = -y$.

## Proof

Let $q(x) = [x]$. It is continuous and onto, as shown on the page proving that $\mathbb{R}P^2$ is
[compact](../compact.md).

*The fibres.* If $x = y$ or $x = -y$, then $[x] = [y]$. Conversely, if $[x] = [y]$ then $x = a y$
for some real $a$, and taking norms gives $1 = |a|$, so $a = 1$ or $a = -1$.

*$q$ is a quotient map.* The space $\mathbb{R}P^2$ is Hausdorff, since it is
[metrizable](../metrizable.md). A continuous map from the [compact](../../sphere/compact.md) space
$S^2$ to a Hausdorff space is closed: a closed subset of $S^2$ is compact, its image is compact,
and so its image is closed. A continuous closed map onto a space is a quotient map: if
$q^{-1}(A)$ is closed then $A = q(q^{-1}(A))$ is closed. $\blacksquare$
