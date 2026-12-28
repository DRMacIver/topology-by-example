---
name: Cantor sets in the discrete tail extension
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.DiscreteTailExtension.containsCantor_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The roots form a closed copy of $X$ and every point in the added
rows is isolated.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
