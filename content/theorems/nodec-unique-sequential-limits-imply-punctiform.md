---
name: Compact connected sets in nodec spaces with unique sequential limits
kind: implication
hypotheses: [nodec, unique-sequential-limits]
conclusion: punctiform
status: lean
lean: TopologyByExample.NodecSpace.punctiform_of_unique
---
## Statement

Every [nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [punctiform](../properties/punctiform.md).

## Proof

Let $K$ be compact and connected. The space is
[$T_1$](unique-sequential-limits-implies-t1.md), so any isolated
point of the space in $K$ is clopen in $K$ and
[must be its only point](preconnected-subset-clopen.md). Otherwise $K$ is
[finite](nodec-unique-sequential-limits-compact-nonisolated.md),
since all its points are nonisolated in the ambient space.
As a finite $T_1$ space it is discrete, so again it has at most
one point. $\blacksquare$
