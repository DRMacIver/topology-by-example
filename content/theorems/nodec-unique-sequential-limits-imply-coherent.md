---
name: 'Nodec spaces with unique sequential limits are coherent'
kind: implication
hypotheses: [unique-sequential-limits, nodec]
conclusion: coherent
status: lean
lean: TopologyByExample.NodecSpace.coherent_of_unique
---
## Statement

Every [nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $K,L$ be compact sets. Each is
[sequentially compact](nodec-countably-compact-subsets.md).
From any sequence in $K\cap L$ take a subsequence converging to a
point of $K$, then a further subsequence converging to a point of $L$.
Uniqueness of limits makes the two points equal. Thus $K\cap L$ is
sequentially compact, hence
[countably compact](sequentially-compact-implies-countably-compact.md).

Given an open cover of $K\cap L$, finitely many members cover all its
points that are nonisolated in the ambient space, since there are
[only finitely many](nodec-unique-sequential-limits-compact-nonisolated.md).
An infinite remainder would have an accumulation point in $K\cap L$.
This point could be neither in the chosen open sets nor isolated,
an impossibility. Covering the finitely many remaining points now
gives a finite subcover. $\blacksquare$
