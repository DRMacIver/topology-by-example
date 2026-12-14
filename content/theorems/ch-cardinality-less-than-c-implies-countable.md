---
name: Under CH, every space of cardinality less than continuum is countable
kind: implication
hypotheses: [cardinality-less-than-c]
conclusion: countable
axioms: [ch]
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every space of [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) is [countable](../properties/countable.md).

## Proof

Under the continuum hypothesis, $\mathfrak{c} = \aleph_1 = \aleph_0^+$. Any set $X$ with $|X| < \mathfrak{c} = \aleph_0^+$ satisfies $|X| \le \aleph_0$, so $X$ is countable. $\blacksquare$
