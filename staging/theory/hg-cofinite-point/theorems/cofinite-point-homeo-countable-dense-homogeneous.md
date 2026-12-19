---
name: Cofinite-point extensions and countable dense homogeneity
kind: transfer
operator: cofinite-point
clauses:
- - ~arg1.t2
  - arg1.has-isolated-point
  - arg1.finite
  - ~arg1.separable
  - ~result.countable-dense-homogeneous
- - arg1.separable
  - result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.cofinitePoint_countable_dense_homogeneous
---
## Statement

Let $X$ be a nonempty [Hausdorff](../properties/t2.md) space with no [isolated point](../properties/has-isolated-point.md), and let $E(X) = X \cup \{p\}$ be its [cofinite-point extension](../operators/cofinite-point.md). If $X$ is separable, $E(X)$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md). Without any hypothesis on $X$, if $X$ is not separable then $E(X)$ is countable dense homogeneous.

## Proof

A nonempty open subset of $X$ is infinite: if it were finite, deleting all but one of its points would leave an open singleton. Two points of $X$ have disjoint neighbourhoods in $X$, which are open in $E(X)$. On the other hand a neighbourhood of $p$ is cofinite, and a neighbourhood of a point of $X$ contains a nonempty open subset of $X$, so they meet. Hence $p$ is the only point of $E(X)$ that cannot be separated from any point by disjoint open sets, and every homeomorphism of $E(X)$ fixes $p$ and restricts to a homeomorphism of $X$. Conversely every homeomorphism $f$ of $X$ extends to $E(X)$ by fixing $p$: it carries open subsets of $X$ to open subsets of $X$ and cofinite sets to cofinite sets. So restriction is an isomorphism $\operatorname{Homeo}(E(X)) \cong \operatorname{Homeo}(X)$, and the orbits of $E(X)$ are $\{p\}$ and the orbits of $X$. A set is dense in $E(X)$ when its trace on $X$ is dense in $X$, since every open set containing $p$ meets $X$ in a nonempty open set. If $D$ is a countable dense subset of $X$, then $D$ and $D \cup \{p\}$ are countable dense subsets of $E(X)$, and no homeomorphism carries the first onto the second, because $p$ is fixed. If $X$ is not separable, neither is $E(X)$, since a dense subset of $E(X)$ meets $X$ in a dense subset of $X$; so $E(X)$ has no countable dense subset and is countable dense homogeneous vacuously. $\blacksquare$
