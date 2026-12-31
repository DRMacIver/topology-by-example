---
name: 'A countably compact subspace test for strong KC at infinity'
kind: general
concerns:
  properties: [strongly-kc, kc-space, countably-compact, compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.strong_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [strongly KC](../properties/strongly-kc.md) if and only if
$X^*$ is [KC](../properties/kc-space.md) and every
[countably compact](../properties/countably-compact.md) subset of $X$
is [compact](../properties/compact.md).

## Proof

For necessity, strong KC implies KC and makes each countably compact
subset of $X$ closed in the compact space $X^*$, hence compact.

Conversely, take a countably compact $A\subseteq X^*$. If it misses
$\infty$, it is compact by hypothesis. Otherwise every closed compact
$K\subseteq X$ is closed in $X^*$, so $A\cap K$ is countably compact,
hence compact. The [compactness test at infinity](one-point-compact-subspace-test.md)
makes $A$ compact in this case too. It is therefore closed by KC.
$\blacksquare$
