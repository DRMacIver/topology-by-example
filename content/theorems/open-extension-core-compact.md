---
name: An open extension is core-compact iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.OpenExtension.coreCompactSpace_iff
---
## Statement

$X^{\triangledown}$ is [core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

Because $X^{\triangledown}$ is compact, $X^{\triangledown} \ll X^{\triangledown}$; for proper open subsets $V, U \subseteq X$, the way-below relation $V \ll U$ in $X^{\triangledown}$ is identical to that in $X$. $\blacksquare$
