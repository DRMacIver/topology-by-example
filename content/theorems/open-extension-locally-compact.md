---
name: An open extension is locally compact iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.OpenExtension.locallyCompactSpace_iff
---
## Statement

$X^{\triangledown}$ is [locally compact](../properties/locally-compact.md) if and only if $X$ is locally compact.

## Proof

The only open neighbourhood of $p$ is the compact space $X^{\triangledown}$, and because $X$ is open in $X^{\triangledown}$, compact neighbourhood bases at points of $X$ agree with those in $X$. $\blacksquare$
