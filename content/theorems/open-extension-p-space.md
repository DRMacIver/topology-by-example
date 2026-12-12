---
name: The P-space property and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.OpenExtension.pSpace_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [a P-space](../properties/p-space.md) if and only if $X$ is a P-space.

## Proof

The P-space property passes to subspaces, since countable intersections commute with restriction. Conversely, a countable intersection of open sets in the extension has open trace on $X$. If it contains the added point, every participating set is the whole space. This gives openness in the extension. $\blacksquare$
