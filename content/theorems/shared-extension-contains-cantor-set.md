---
name: Cantor sets in the shared extension
kind: transfer
operator: shared-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.SharedExtension.containsCantor_iff
---
## Statement

The [shared extension](../operators/shared-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The leaves and all shared points are isolated. Their complement
is the closed copy of $X$.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
