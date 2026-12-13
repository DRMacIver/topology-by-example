---
name: The P-space property and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.ClosedExtension.pSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is [a P-space](../properties/p-space.md) if and only if $X$ is a P-space.

## Proof

The P-space property passes to subspaces, since countable intersections commute with restriction. Conversely, a countable intersection of open sets in the extension has open trace on $X$. If the intersection is nonempty, each set contains the added point and so does the intersection. This gives openness in the extension. $\blacksquare$
