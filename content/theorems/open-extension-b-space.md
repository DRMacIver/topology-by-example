---
name: 'An open extension is $B$-space iff the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: b-space
status: lean
lean: TopologyByExample.OpenExtension.bSpace_iff
---
## Statement

$X^{\triangledown}$ is [$B$-space](../properties/b-space.md) if and only if $X$ is $B$-space.

## Proof

The principal upper set $\uparrow p = X^{\triangledown}$ is open, and for $x \in X$ the principal upper set $\uparrow x$ in $X^{\triangledown}$ coincides with $\uparrow x$ in $X$. $\blacksquare$
