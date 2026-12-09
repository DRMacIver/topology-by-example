---
name: 'An open extension is $d$-space iff the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: d-space
status: lean
lean: TopologyByExample.OpenExtension.dSpace_iff
---
## Statement

$X^{\triangledown}$ is [$d$-space](../properties/d-space.md) if and only if $X$ is $d$-space.

## Proof

The adjoined point $p$ is the least element of $X^{\triangledown}$ in the specialisation order. Every nonempty directed subset of $X^{\triangledown}$ is either $\{p\}$ (with least upper bound $p$) or meets $X$ in a cofinal directed subset of $X$, whose least upper bound and closure agree with those in $X$. $\blacksquare$
