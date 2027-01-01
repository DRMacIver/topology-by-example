---
name: The closed extension is convergently strongly Choquet iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if $X$ is.

## Proof

While marks lie in $X$, play its strategy on the traces and adjoin the new point to each reply. If all marks lie there, the limit still works because every neighbourhood of an old point contains the new point. If the new point is marked, reply with its open singleton and continue there. Conversely use the [closed subspace theorem](convergent-choquet-subspaces.md). $\blacksquare$
