---
name: A disjoint sum is hereditarily realcompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hereditarily-realcompact
status: lean
lean: TopologyByExample.hereditarilyRealcompact_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[hereditarily realcompact](../properties/hereditarily-realcompact.md)
if and only if both summands are hereditarily realcompact.

## Proof

*If $X$ and $Y$ are hereditarily realcompact.* Every subspace of
$X \sqcup Y$ is the disjoint sum of its traces in $X$ and $Y$. Each trace
is realcompact, and
[a disjoint sum of realcompact spaces is realcompact](sum-realcompact.md).

*If $X \sqcup Y$ is hereditarily realcompact.* Every subspace of either
summand is a subspace of the sum, so it is realcompact. $\blacksquare$
