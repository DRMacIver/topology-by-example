---
name: Compact KC Toronto spaces are finite
kind: implication
hypotheses: [compact, kc-space, toronto]
conclusion: finite
status: lean
lean: TopologyByExample.TorontoSpace.finite_of_compact_kc
---
## Statement

Every [compact](../properties/compact.md) [KC](../properties/kc-space.md)
[Toronto](../properties/toronto.md) space is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. For each $x\in X$, deleting $x$ preserves the cardinality.
Thus $X\setminus\{x\}$ is homeomorphic to $X$, hence compact and therefore closed.
It follows that $X$ is discrete, contradicting compactness. $\blacksquare$
