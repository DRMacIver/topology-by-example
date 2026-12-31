---
name: 'Strong KC at infinity when closed countably compact subsets are compact'
kind: general
concerns:
  properties: [strongly-kc, k1-space, countably-compact, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.strong_closed_iff
---
## Statement

Suppose every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is [compact](../properties/compact.md). Then the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [strongly KC](../properties/strongly-kc.md) if and only if
$X$ is a strongly KC [$k_1$-space](../properties/k1-space.md).

## Proof

Strong KC passes to subspaces. If $X^*$ is strongly KC it is also KC,
so $X$ is a [$k_1$-space](one-point-compactification-kc-compact-coherence.md).

Conversely a strongly KC $k_1$-space has KC one-point compactification
by the same criterion. Every countably compact subset of $X$ is closed
and hence compact by assumption. Apply the
[countably compact subspace test](one-point-strongly-kc-subspace-test.md).
$\blacksquare$
