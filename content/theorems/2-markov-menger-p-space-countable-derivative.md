---
name: The first derivative of a Hausdorff 2-Markov Menger P-space is countable
kind: general
concerns: {properties: [p-space, 2-markov-menger, t2, scattered]}
status: lean
lean: TopologyByExample.PSpace.countable_nonisolated
---
## Statement

In a Hausdorff [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md), at most countably many points
are non-isolated.

## Proof

Cover the space by [clopen neighbourhoods](2-markov-menger-p-space-clopen-neighbourhood.md)
each containing at most one non-isolated point. Playing this cover
every inning gives a countable subcover. $\blacksquare$
