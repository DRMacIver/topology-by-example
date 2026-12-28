---
name: 'The complete graph test'
order: 10
when: [selective, full]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.full_strong_iff
---
## Statement

Suppose $K$ is selective and the graph is complete. Then $X$
is [continuously Urysohn](../../../theorems/continuously-urysohn-weakly.md)
if and only if $A$ is countable.

## Proof

*Countably many codes give separation.* At threshold zero each
code has only countably many neighbours. Apply
[threshold raising](thinning.md) and the [cutoff criterion](cutoffs.md).

*Separation gives countably many codes.* Let $n$ be the
[cutoffs](cutoffs.md). Assign to $a$ the integer $n(a)$ and
the first $n(a)$ bits of $a$. If two distinct codes received the
same data, their edge would reach both thresholds. The data
therefore distinguish the codes and take only countably many values. $\blacksquare$
