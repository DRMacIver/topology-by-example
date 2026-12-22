---
name: Strong connectedness in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.PrivateExtension.stronglyConnected_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [strongly connected](../properties/strongly-connected.md) if and only if $X$ is.

## Proof

Every continuous real function on the extension takes the same
value at a leaf and its original point, since every neighbourhood
of the latter contains the leaf. Thus each such function factors
through the projection, and every continuous real function on $X$
pulls back along the projection. $\blacksquare$
