---
name: Cantor sets in the private sequence extension
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.FiniteLeafExtension.containsCantor_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

Each term $d(x,n)$ in every added sequence is isolated.
The original points form a closed copy of $X$.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
