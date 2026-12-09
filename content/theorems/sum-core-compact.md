---
name: A disjoint sum is core-compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.coreCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [core-compact](../properties/core-compact.md) if and only if $X$ and $Y$ are both core-compact.

## Proof

An open set $V_X \sqcup V_Y$ is way below $U_X \sqcup U_Y$ in $X \sqcup Y$ if and only if $V_X \ll U_X$ in $X$ and $V_Y \ll U_Y$ in $Y$. $\blacksquare$
