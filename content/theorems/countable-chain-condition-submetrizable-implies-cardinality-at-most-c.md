---
name: Submetrizable spaces with the countable chain condition have cardinality at most the continuum
kind: implication
hypotheses: [countable-chain-condition, submetrizable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.cardinal_le_continuum_of_ccc_submetrizable
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space with the [countable chain condition](../properties/countable-chain-condition.md) has [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Let $\sigma$ be a metrizable topology on $X$ coarser than the given one, and fix a metric $d$ for $\sigma$. A family of pairwise disjoint nonempty $\sigma$-open sets is also such a family in the given topology, so it is countable.

*$(X, \sigma)$ is separable.* For each $n$ choose, by Zorn's lemma, a maximal family $\mathcal{M}_n$ of pairwise disjoint balls of radius $2^{-n}$; it is countable. Let $D$ be the set of centres of the balls in all the families $\mathcal{M}_n$, a countable set. For $x \in X$ and any $n$, the ball $B(x, 2^{-n})$ meets some member $B(c, 2^{-n})$ of $\mathcal{M}_n$ by maximality, so $d(x, c) < 2^{-n+1}$. Hence $D$ is dense.

Every point of $X$ is the $\sigma$-limit of a sequence in $D$. There are at most $\aleph_0^{\aleph_0} = \mathfrak{c}$ sequences in $D$, and each has at most one limit since $\sigma$ is Hausdorff, so $|X| \le \mathfrak{c}$. $\blacksquare$
