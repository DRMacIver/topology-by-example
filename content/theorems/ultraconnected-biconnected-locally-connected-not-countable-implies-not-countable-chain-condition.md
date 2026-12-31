---
name: Uncountable ultraconnected biconnected locally connected spaces fail the countable chain condition
kind: implication
hypotheses: [ultraconnected, biconnected, locally-connected, ~countable]
conclusion: ~countable-chain-condition
status: lean
lean: TopologyByExample.not_countableChainCondition_of_ultraconnected_biconnected_locallyConnected
---
## Statement

Every uncountable [ultraconnected](../properties/ultraconnected.md), [biconnected](../properties/biconnected.md), [locally connected](../properties/locally-connected.md) space fails the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Because $X$ is uncountable, it is infinite and in particular has at least two distinct points. As every T₁ ultraconnected space has at most one point, $X$ is not T₁. Since [non-T₁ dispersion-free biconnected spaces are finite](not-t1-biconnected-not-dispersion-implies-finite.md), $X$ must have a dispersion point. Because $|X| \ge 3$, the [excluded point characterisation for ultraconnected locally connected dispersion spaces](ultraconnected-has-dispersion-point-locally-connected-at-least-three-points-excluded-point.md) provides a point $p \in X$ such that $\{x\}$ is open for every $x \in X \setminus \{p\}$. These singletons form an uncountable pairwise disjoint family of nonempty open sets in $X$. $\blacksquare$
