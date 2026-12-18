---
name: Countable dispersion sets in locally connected spaces without isolated points
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, ~has-isolated-point]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_locallyConnected_dispersion_noIsolated
---
## Statement

Every [locally connected](../properties/locally-connected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) and no [isolated point](../properties/has-isolated-point.md) is [separable](../properties/separable.md).

## Proof

Let $D$ be a countable dispersion set. Every nonempty open set contains a nonempty connected open set $V$. Since there are no isolated points, $V$ contains at least two points. If $V$ missed $D$, it would be a connected subset of the totally disconnected complement of $D$, a contradiction. Hence $D$ is dense. $\blacksquare$
