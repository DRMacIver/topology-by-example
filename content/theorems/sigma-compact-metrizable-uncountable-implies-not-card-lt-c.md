---
name: Uncountable sigma-compact metrizable spaces have cardinality at least continuum
kind: implication
hypotheses: [sigma-compact, metrizable, ~countable]
conclusion: ~cardinality-less-than-c
status: lean
lean: TopologyByExample.SmallPropertySets.not_card_lt_continuum_of_sigmaCompact_metrizable_not_countable
---
## Statement

No uncountable [$\sigma$-compact](../properties/sigma-compact.md) [metrizable](../properties/metrizable.md) space has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Write $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact. Since $X$ is uncountable, some compact subspace $K_n$ is uncountable. Being compact and metrizable, $K_n$ is second countable, so it cannot be scattered (every scattered second-countable space is countable). As a non-scattered compact Hausdorff space, $K_n$ has cardinality at least $\mathfrak{c}$, and therefore $|X| \ge \mathfrak{c}$. $\blacksquare$
