---
name: 'Weakly locally compact almost discrete spaces are locally compact'
kind: implication
hypotheses: [almost-discrete, weakly-locally-compact]
conclusion: locally-compact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.locallyCompactSpace
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [almost discrete](../properties/almost-discrete.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. An isolated point $x$ has the compact neighbourhood $\{x\}$, which is contained in every other one. Let $K$ be a compact neighbourhood of $p$ and let $U$ be any neighbourhood of $p$. The set $X \setminus U$ does not contain $p$, so it is open. Hence $U$ is closed, and $K \cap U$ is a compact neighbourhood of $p$ contained in $U$. $\blacksquare$
