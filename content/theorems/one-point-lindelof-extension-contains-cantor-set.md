---
name: Cantor sets in the one-point Lindelöf extension
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.LindelofExtension.containsCantor_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The original copy of $X$ is open and its complement is the singleton
$\{\infty\}$.
Apply the [closed point criterion](cantor-adjoin-closed-point.md). $\blacksquare$
