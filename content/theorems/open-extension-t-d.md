---
name: 'An open extension is $T_D$ iff the space is'
kind: transfer
operator: open-extension
rule: iff-all
property: t-d
status: lean
lean: TopologyByExample.OpenExtension.tdSpace_iff
---
## Statement

$X^{\triangledown}$ is [$T_D$](../properties/t-d.md) if and only if $X$ is $T_D$.

## Proof

The adjoined point $p$ is closed and therefore locally closed in $X^{\triangledown}$; because $X$ is open in $X^{\triangledown}$, a singleton $\{x\}$ with $x \in X$ is locally closed in $X^{\triangledown}$ if and only if it is locally closed in $X$. $\blacksquare$
