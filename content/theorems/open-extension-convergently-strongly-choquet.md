---
name: The open extension is convergently strongly Choquet iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if $X$ is.

## Proof

While the new point is marked the only move and reply are the whole space. If this continues forever the new point witnesses convergence. At the first old mark restrict to the open copy of $X$ and begin its strategy. All later moves stay there. Conversely, restrict play to that open copy. $\blacksquare$
