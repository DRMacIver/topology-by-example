---
name: 'A closed extension is $T_D$ iff the space is'
kind: transfer
operator: closed-extension
rule: iff-all
property: t-d
status: lean
lean: TopologyByExample.ClosedExtension.tdSpace_iff
---
## Statement

$X^+$ is [$T_D$](../properties/t-d.md) if and only if $X$ is $T_D$.

## Proof

The adjoined singleton $\{p\}$ is open and therefore locally closed in $X^+$; because $X$ is closed in $X^+$, a singleton $\{x\}$ ($x \in X$) is locally closed in $X^+$ if and only if it is locally closed in $X$. $\blacksquare$
