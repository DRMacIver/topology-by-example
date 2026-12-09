---
name: An open extension is well-filtered iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.OpenExtension.wellFilteredSpace_iff
---
## Statement

$X^{\triangledown}$ is [well-filtered](../properties/well-filtered.md) if and only if $X$ is well-filtered.

## Proof

The compact saturated subsets of $X^{\triangledown}$ are $X^{\triangledown}$ itself and the compact saturated subsets of $X$. A filtered family either consists solely of $X^{\triangledown}$ or has a cofinal subfamily of compact saturated subsets of $X$, reducing well-filteredness directly to $X$. $\blacksquare$
