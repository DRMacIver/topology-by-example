---
name: Countable topologies and the one-point Lindelöf extension
kind: transfer
operator: one-point-lindelof-extension
rule: iff-all
property: countably-many-open-sets
status: lean
lean: TopologyByExample.LindelofExtension.countableOpens_iff
---
## Statement

The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
of $X$ has [countably many open sets](../properties/countably-many-open-sets.md)
if and only if $X$ does.

## Proof

All open sets of $X$ remain open. An open set containing the new
point is determined by its open trace on $X$. In particular, at
most countably many such sets are added when the original topology
is countable. $\blacksquare$
