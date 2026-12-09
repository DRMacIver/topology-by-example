---
name: 'An open extension is $C$-space iff the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: c-space
status: lean
lean: TopologyByExample.OpenExtension.cSpace_iff
---
## Statement

$X^{\triangledown}$ is [$C$-space](../properties/c-space.md) if and only if $X$ is $C$-space.

## Proof

At the adjoined point $p$, $\operatorname{int}(\uparrow p) = X^{\triangledown}$; for points in the open subspace $X$, principal upper sets and their interiors agree with those in $X$. $\blacksquare$
