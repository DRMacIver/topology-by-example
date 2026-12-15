---
name: Non-scattered completely metrizable spaces have cardinality at least the continuum
kind: implication
hypotheses: [completely-metrizable, ~scattered]
conclusion: ~cardinality-less-than-c
status: lean
lean: TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered
lean_proof: "not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)"
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md) space that is not [scattered](../properties/scattered.md) has cardinality at least $\mathfrak{c}$; that is, it does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Suppose $X$ is completely metrizable and not scattered, and fix a complete metric for its topology. Some nonempty subset $A$ has no isolated points, and then its closure $P$ is a nonempty closed set with no isolated points: a point $p \in P$ and a neighbourhood $U$ of $p$ give a point $a \in A \cap U$, and $U$, a neighbourhood of $a$, contains a further point of $A$, so $U$ contains a point of $P$ other than $p$. By the theorem on [Cantor injections into perfect complete metric sets](perfect-complete-metric-cantor-injection.md), there is an injection of $\{0, 1\}^{\mathbb{N}}$ into $P$. So $|X| \ge 2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
