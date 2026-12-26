---
name: 'Countability of a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.LindelofExtension.countable_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) $L(X)$ is
[countable](../properties/countable.md) if and only if $X$ is countable.

## Proof

Adjoining one point preserves countability. Conversely, $X$ is a subset of $L(X)$. $\blacksquare$
