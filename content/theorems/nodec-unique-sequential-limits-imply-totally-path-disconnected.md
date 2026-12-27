---
name: 'Paths are constant in nodec spaces with unique sequential limits'
kind: implication
hypotheses: [unique-sequential-limits, nodec]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.NodecSpace.totallyPathDisconnected_of_unique
---
## Statement

Every [nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of a path is compact and connected. Any isolated point of
the ambient space in the image is clopen by
[$T_1$](unique-sequential-limits-implies-t1.md), so it must be the
whole image. If the image contains no such point, it is
[finite](nodec-unique-sequential-limits-compact-nonisolated.md)
and hence discrete by $T_1$. Connectedness again forces a singleton. $\blacksquare$
