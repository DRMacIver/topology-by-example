---
name: Scattered locally compact metrizable spaces are locally countable
kind: implication
hypotheses: [scattered, locally-compact, metrizable]
conclusion: locally-countable
status: lean
lean: TopologyByExample.Characterisations.locallyCountableSpace_of_scattered_locallyCompact_metrizable
---
## Statement

Every [scattered](../properties/scattered.md), [locally compact](../properties/locally-compact.md), [metrizable](../properties/metrizable.md) space is [locally countable](../properties/locally-countable.md).

## Proof

Every point $x \in X$ has a compact neighbourhood $K$. As a compact metrizable subspace, $K$ is second-countable; as a subspace of a scattered space, $K$ is scattered. Every scattered second-countable space is countable, so $K$ is a countable neighbourhood of $x$. $\blacksquare$
