---
name: Countable homogeneous non-discrete metrizable spaces admit a topological group structure
kind: implication
hypotheses: [countable, homogeneous, metrizable, ~discrete]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.SierpinskiRationals.admitsTopologicalGroup_of_countable_homogeneous_metrizable_not_discrete
---
## Statement

Every [countable](../properties/countable.md) [homogeneous](../properties/homogeneous.md) non-[discrete](../properties/discrete.md) [metrizable](../properties/metrizable.md) space [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Because the space $X$ is non-discrete and homogeneous, it is nonempty and has no isolated points (an isolated point would force every point to be isolated by homogeneity). Choose a compatible metric on $X$. Since $X$ is countable, around every point $x$ the set of distances $\{d(x, y) : y \in X\}$ is countable, so arbitrarily small open balls $B(x, r)$ with $r$ outside this set are clopen; thus $X$ is zero-dimensional.

By Sierpiński's theorem, every nonempty countable zero-dimensional metric space without isolated points is homeomorphic to $\mathbb{Q}$. Recursively partition $X$, and then each resulting cell at level $n$, into a $\mathbb{Z}$-indexed family of pairwise disjoint nonempty clopen cells of diameter less than $1 / (n + 1)$. Each point $x \in X$ receives a unique address in $\mathbb{Z}^\mathbb{N}$, and pulling back the lexicographic order on $\mathbb{Z}^\mathbb{N}$ equips $X$ with a countable dense linear order without endpoints whose order topology agrees with the metric topology. By Cantor's back-and-forth theorem, $X$ is order-isomorphic, and hence homeomorphic, to $\mathbb{Q}$. Transporting the additive topological group structure of $\mathbb{Q}$ along this homeomorphism equips $X$ with a compatible topological group structure. $\blacksquare$
