---
name: 'A compactness test for one-point Lindelöf extensions'
kind: general
concerns:
  operators: [one-point-lindelof-extension]
  properties: [compact, countable]
status: lean
lean: TopologyByExample.LindelofExtension.compact_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ is [compact](../properties/compact.md) if and only if every
[countable](../properties/countable.md) closed subset of $X$ is compact.

## Proof

A countable closed subset of $X$ is also closed in $L(X)$, so is compact if
the extension is compact. Conversely, given an open cover of $L(X)$, choose
a member containing $\infty$. Its complement is a countable closed subset
of $X$, so finitely many more members cover it. $\blacksquare$
