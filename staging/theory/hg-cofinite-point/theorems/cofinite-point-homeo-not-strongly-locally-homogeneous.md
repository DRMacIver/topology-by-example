---
name: Cofinite-point extensions and strong local homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~result.strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_not_strongly_locally_homogeneous
---
## Statement

Let $X$ be a nonempty [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). Then $E(X)$ is not [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

A nonempty open subset of $X$ is infinite: if it were finite, deleting all but one of its points would leave an open singleton. Two points of $X$ have disjoint neighbourhoods in $X$, which are open in $E(X)$. On the other hand a neighbourhood of $p$ is cofinite, and a neighbourhood of a point of $X$ contains a nonempty open subset of $X$, so they meet. Hence $p$ is the only point of $E(X)$ that cannot be separated from any point by disjoint open sets, and every homeomorphism of $E(X)$ fixes $p$ and restricts to a homeomorphism of $X$. Conversely every homeomorphism $f$ of $X$ extends to $E(X)$ by fixing $p$: it carries open subsets of $X$ to open subsets of $X$ and cofinite sets to cofinite sets. So restriction is an isomorphism $\operatorname{Homeo}(E(X)) \cong \operatorname{Homeo}(X)$, and the orbits of $E(X)$ are $\{p\}$ and the orbits of $X$. Every open set containing $p$ also contains a point of $X$, and no homeomorphism moves $p$. $\blacksquare$
