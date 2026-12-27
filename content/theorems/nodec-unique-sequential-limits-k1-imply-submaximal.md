---
name: 'Nodec $k_1$-spaces with unique sequential limits are submaximal'
kind: implication
hypotheses: [unique-sequential-limits, k1-space, nodec]
conclusion: submaximal
status: lean
lean: TopologyByExample.NodecSpace.submaximal_of_k1_unique
---
## Statement

A [nodec](../properties/nodec.md) [$k_1$-space](../properties/k1-space.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [submaximal](../properties/submaximal.md).

## Proof

Every dense set $D$ contains each isolated point. Its complement
therefore meets each compact set in a
[finite set](nodec-unique-sequential-limits-compact-nonisolated.md),
which is closed by [$T_1$](unique-sequential-limits-implies-t1.md).
The $k_1$ property makes the complement of $D$ closed, so $D$ is open. $\blacksquare$
