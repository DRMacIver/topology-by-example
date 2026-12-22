---
name: 'Countable metrizable spaces with an abelian homeomorphism group are finite'
kind: implication
hypotheses: [countable, metrizable, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.CountableMetrizable.finite_of_abelian
---
## Statement

Every [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

Let $X$ be an infinite countable metrizable space. By
[the argument for countable homeomorphism groups](countable-metrizable-countable-homeomorphism-group-implies-finite.md), one of the following
holds.

* There is a sequence of distinct points $a_n \in X$ such that for every permutation $\sigma$ of $\mathbb N$ some homeomorphism of $X$ sends
  $a_n$ to $a_{\sigma(n)}$ for all $n$. The transpositions $(0\;1)$ and $(1\;2)$ do not commute, so neither do the corresponding homeomorphisms.
* The space $X$ is the disjoint union of a finite clopen set and a clopen copy of $\mathbb Q$. Then the maps $q \mapsto q + 1$ and $q \mapsto 2q$ on the copy of $\mathbb Q$, extended by the identity, do not commute.

So the homeomorphism group of $X$ is not abelian. $\blacksquare$
