---
name: 'Homogeneous partition spaces of density at most $\mathfrak c$ with more than $\mathfrak c$ points are locally injectively path connected'
kind: implication
hypotheses: [partition-topology, homogeneous, density-at-most-c, ~cardinality-at-most-c]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.HomogeneousPartition.locallyInjectivelyPathConnected_of_density
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md) space with a [partition topology](../properties/partition-topology.md). Suppose that $X$ has [more than $\mathfrak c$ points](../properties/cardinality-at-most-c.md) and [density at most $\mathfrak c$](../properties/density-at-most-c.md). Then $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

The closures of the points of $X$ form a partition of $X$ into open sets, and each open set is a union of these
classes. Homeomorphisms permute the classes, so by homogeneity all classes have the same cardinality $\lambda$. Let
$\kappa$ be the number of classes. Then $|X| = \kappa\lambda$.

A dense set meets every class, so $\kappa \le \mathfrak c$. If $\lambda < \mathfrak c$, then
$|X| = \kappa\lambda \le \mathfrak c$, which is false. Hence $\lambda \ge \mathfrak c$. Every open neighbourhood of a point $x$ contains the class of $x$, which is open and
indiscrete. If $y \neq z$ belong to this class, there is an injection of $(0, 1)$ into the class without $y$ and $z$.
Extending it by $0 \mapsto y$ and $1 \mapsto z$ gives an injective path from $y$ to $z$, since every map into an
indiscrete space is continuous. $\blacksquare$
