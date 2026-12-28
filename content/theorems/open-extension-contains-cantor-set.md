---
name: Cantor sets in the open extension
kind: transfer
operator: open-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.OpenExtension.containsCantor_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The original space is open in the extension and the only other point
is the new closed point.
Apply the [closed point criterion](cantor-adjoin-closed-point.md). $\blacksquare$
