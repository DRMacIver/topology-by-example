---
name: Cantor sets in the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.AlexandroffDuplicate.containsCantor_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The inner copy of $X$ is closed, and all outer points are isolated.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
