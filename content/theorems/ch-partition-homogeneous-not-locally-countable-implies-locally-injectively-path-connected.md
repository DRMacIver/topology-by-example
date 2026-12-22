---
name: 'Under CH, homogeneous partition spaces that are not locally countable are locally injectively path connected'
kind: implication
hypotheses: [partition-topology, homogeneous, ~locally-countable]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.HomogeneousPartition.locallyInjectivelyPathConnected_of_ch
axioms: [ch]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every [homogeneous](../properties/homogeneous.md) space with a [partition topology](../properties/partition-topology.md) that is not [locally countable](../properties/locally-countable.md) is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $X$ be such a space. The closures of the points of $X$ form a partition of $X$ into open sets, and each open set is a union of these
classes. Homeomorphisms permute the classes, so by homogeneity all classes have the same cardinality $\lambda$.
If $\lambda$ were countable, the classes would be countable open sets, and $X$ would be locally countable. So
$\lambda \ge \aleph_1 = \mathfrak c$. Every open neighbourhood of a point $x$ contains the class of $x$, which is open and
indiscrete. If $y \neq z$ belong to this class, there is an injection of $(0, 1)$ into the class without $y$ and $z$.
Extending it by $0 \mapsto y$ and $1 \mapsto z$ gives an injective path from $y$ to $z$, since every map into an
indiscrete space is continuous. $\blacksquare$
