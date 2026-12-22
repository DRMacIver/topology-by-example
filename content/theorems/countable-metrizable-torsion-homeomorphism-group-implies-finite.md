---
name: 'Countable metrizable spaces with a torsion homeomorphism group are finite'
kind: implication
hypotheses: [countable, metrizable, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.CountableMetrizable.finite_of_torsion
---
## Statement

Every [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

Let $X$ be an infinite countable metrizable space. By
[the argument for countable homeomorphism groups](countable-metrizable-countable-homeomorphism-group-implies-finite.md), one of the following
holds.

* There is a sequence of distinct points $a_n \in X$ such that for every permutation $\sigma$ of $\mathbb N$ some homeomorphism of $X$ sends
  $a_n$ to $a_{\sigma(n)}$ for all $n$. For a permutation $\sigma$ of $\mathbb N$ with an infinite cycle, no positive power of the homeomorphism that sends $a_n$ to $a_{\sigma(n)}$ is the identity.
* The space $X$ is the disjoint union of a finite clopen set and a clopen copy of $\mathbb Q$. Then the homeomorphism of $X$ that is $q \mapsto q + 1$ on the copy of $\mathbb Q$ and the identity elsewhere has infinite order.

So the homeomorphism group of $X$ is not a torsion group. $\blacksquare$
