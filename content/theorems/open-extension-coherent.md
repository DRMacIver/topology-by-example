---
name: An open extension is coherent iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.OpenExtension.coherentSpace_iff
---
## Statement

$X^{\triangledown}$ is [coherent](../properties/coherent.md) if and only if $X$ is coherent.

## Proof

Every compact saturated subset of $X^{\triangledown}$ is either $X^{\triangledown}$ or a compact saturated subset of $X$, so binary intersections reduce directly to those in $X$. $\blacksquare$
