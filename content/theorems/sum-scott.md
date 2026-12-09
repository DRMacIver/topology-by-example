---
name: A disjoint sum is Scott-topologised iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: scott
status: lean
lean: TopologyByExample.scottTopologySpace_sum_iff
---
## Statement

$X \sqcup Y$ is [Scott-topologised](../properties/scott.md) if and only if $X$ and $Y$ are both Scott-topologised.

## Proof

Both saturation and directedness under the specialisation preorder decompose over the disjoint clopen summands $X$ and $Y$, so a subset of $X \sqcup Y$ is Scott-open if and only if its traces on $X$ and $Y$ are Scott-open. $\blacksquare$
