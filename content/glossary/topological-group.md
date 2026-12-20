---
name: Topological group and Banach space
aliases: [topological group, topological vector space, Banach space, Hilbert space, weak topology, 'weak* topology']
topics: [symmetry-and-groups, metric-and-polish]
summary: Groups and vector spaces with continuous algebraic operations, Banach and Hilbert spaces, and their weak and weak* topologies.
---
## Topological groups and vector spaces

- A **topological group** is a group $G$ equipped with a topology for which multiplication $(x, y) \mapsto xy$ ($G \times G \to G$) and inversion $x \mapsto x^{-1}$ ($G \to G$) are continuous. Every topological group is [homogeneous](../properties/homogeneous.md) and [completely regular](../properties/completely-regular.md); spaces carrying such a structure satisfy [admits a topological group structure](../properties/admits-topological-group-structure.md).
- A **topological vector space** (over $\mathbb{R}$ or $\mathbb{C}$) is a vector space equipped with a topology making vector addition and scalar multiplication continuous (see [real TVS topology](../properties/real-tvs-topology.md)).

## Banach spaces and weak topologies

- A **Banach space** is a normed vector space $(E, \|\cdot\|)$ whose norm metric $d(x, y) = \|x - y\|$ is [complete](pseudometric-and-ultrametric.md). A **Hilbert space** is a Banach space whose norm arises from an inner product.
- The **weak topology** on a Banach space $E$ is the [initial topology](initial-and-final-topologies.md) induced by its continuous dual $E^*$ (all bounded linear functionals $E \to \mathbb{R}$ or $\mathbb{C}$).
- The **weak* topology** on the dual space $E^*$ is the initial topology induced by the evaluation functionals $\varphi \mapsto \varphi(x)$ for $x \in E$. By the Banach–Alaoglu theorem, the closed unit ball of $E^*$ is compact Hausdorff in the weak* topology.

Compact subsets of Banach spaces in the weak topology are [Eberlein compact](../properties/eberlein-compact.md), a central subclass of [Corson compact](../properties/corson-compact.md) spaces.
