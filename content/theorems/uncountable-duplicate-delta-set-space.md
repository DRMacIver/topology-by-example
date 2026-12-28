---
name: 'The $\Delta$ property in duplicates with uncountable fibres'
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.UncountableDuplicate.delta_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is a [$\Delta$-space](../properties/delta-set-space.md)
if and only if $X$ is.

## Proof

The map $i\circ\pi$ retracts the duplicate onto $i(X)$, and every
point outside this copy is isolated. Apply the
[isolated complement criterion](delta-set-space-isolated-retract.md). $\blacksquare$
