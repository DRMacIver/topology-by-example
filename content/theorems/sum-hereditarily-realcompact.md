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

The disjoint sum $X\sqcup Y$ is
[hereditarily realcompact](../properties/hereditarily-realcompact.md)
if and only if both summands are hereditarily realcompact.

## Proof

Every subspace of $X\sqcup Y$ is the disjoint sum of its traces in
$X$ and $Y$. If both spaces are hereditarily realcompact, each trace
is realcompact and so is [their disjoint sum](sum-realcompact.md).
Conversely, every subspace of either summand is a subspace of the sum.
$\blacksquare$
