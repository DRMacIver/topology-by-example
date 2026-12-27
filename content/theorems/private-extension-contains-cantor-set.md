---
name: Cantor sets in the private extension
kind: transfer
operator: private-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.PrivateExtension.containsCantor_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The leaves $x_0,x_1$ are isolated, and the original copy of $X$ is closed.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
