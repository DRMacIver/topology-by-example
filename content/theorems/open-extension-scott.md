---
name: An open extension is Scott-topologised iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: scott
status: lean
lean: TopologyByExample.OpenExtension.scottTopologySpace_iff
---
## Statement

$X^{\triangledown}$ is [Scott-topologised](../properties/scott.md) if and only if $X$ is Scott-topologised.

## Proof

Because $p$ lies below every point in the specialisation order, the only upper set containing $p$ is $X^{\triangledown}$ (which is open), and an upper set contained in $X$ is Scott-open in $X^{\triangledown}$ if and only if it is Scott-open in $X$. $\blacksquare$
