---
name: The category of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.second-category, result.second-category]
  - [~result.second-category, arg1.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ThickLevels.not_isMeagre_cone_iff
lean_proof: "⟨TopologyByExample.ThickLevels.not_isMeagre_cone_iff.2, TopologyByExample.ThickLevels.not_isMeagre_cone_iff.1⟩"
---
## Statement

Let $X$ be a nonempty space. The [thick level cone](../operators/thick-level-cone.md) over $X$ is of the [second category](../properties/second-category.md) if and only if $X$ is.

## Proof

The apex is closed and not isolated. So $\Lambda^+(X)$ is of the second category if and only if its open subspace $X\times S^+$ is.

*The space $S^+$ is of the second category.* Let $M\subseteq S^+$ be the set of the sequences of level $0$, and let $N\subseteq S^+$ be nowhere dense. We claim that $N\cap M$ is nowhere dense for the topology of pointwise convergence. Otherwise it is dense, for this topology, in the set $B$ of all sequences with some fixed initial segment. The points of $M$ have in $M$ the same neighbourhoods for both topologies, so $B\cap M$ is contained in the closure of $N$ in $S^+$. But $B\cap M$ is nonempty and open in $S^+$, a contradiction. Thus if $S^+$ is meagre in itself, then $M$ is meagre for the topology of pointwise convergence. The complement of $M$ is countable, and no point is isolated for pointwise convergence. So the set of all sequences is meagre in itself, in contradiction to the Baire category theorem.

The space $S^+$ is second countable and of the second category. So if $X$ is of the second category, then so is the [product](product-second-category-countable-pi-weight.md) $X\times S^+$. Conversely, if the product is of the second category, then so are [its factors](product-second-category-factors.md). $\blacksquare$
