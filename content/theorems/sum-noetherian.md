---
name: A disjoint sum is Noetherian iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.noetherianSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [Noetherian](../properties/noetherian.md) if and only if $X$ and $Y$ are both Noetherian.

## Proof

An open set $U_X \sqcup U_Y$ in $X \sqcup Y$ is compact if and only if both $U_X$ and $U_Y$ are compact. $\blacksquare$
