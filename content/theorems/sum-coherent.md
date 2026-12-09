---
name: A disjoint sum is coherent iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.coherentSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [coherent](../properties/coherent.md) if and only if $X$ and $Y$ are both coherent.

## Proof

Compact saturated subsets of $X \sqcup Y$ split as disjoint unions $K_X \sqcup K_Y$ across the clopen summands, and $(K_X \sqcup K_Y) \cap (L_X \sqcup L_Y) = (K_X \cap L_X) \sqcup (K_Y \cap L_Y)$ is compact if and only if both pieces are compact. $\blacksquare$
