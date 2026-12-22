---
name: 'Homogeneous partition spaces with the countable chain condition and at least $\mathfrak c$ points are locally injectively path connected'
kind: implication
hypotheses: [partition-topology, homogeneous, countable-chain-condition, ~cardinality-less-than-c]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.HomogeneousPartition.locallyInjectivelyPathConnected_of_ccc
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md) space with a [partition topology](../properties/partition-topology.md). Suppose that $X$ has [at least $\mathfrak c$ points](../properties/cardinality-less-than-c.md) and satisfies the [countable chain condition](../properties/countable-chain-condition.md). Then $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

The closures of the points of $X$ form a partition of $X$ into open sets, and each open set is a union of these
classes. Homeomorphisms permute the classes, so by homogeneity all classes have the same cardinality $\lambda$. Let
$\kappa$ be the number of classes. Then $|X| = \kappa\lambda$.

The classes are pairwise disjoint nonempty open sets, so $\kappa \le \aleph_0$. If $\lambda < \mathfrak c$, then
$|X| = \kappa\lambda < \mathfrak c$, which is false. Hence $\lambda \ge \mathfrak c$. Every open neighbourhood of a point $x$ contains the class of $x$, which is open and
indiscrete. If $y \neq z$ belong to this class, there is an injection of $(0, 1)$ into the class without $y$ and $z$.
Extending it by $0 \mapsto y$ and $1 \mapsto z$ gives an injective path from $y$ to $z$, since every map into an
indiscrete space is continuous. $\blacksquare$
