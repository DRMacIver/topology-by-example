---
name: A Hausdorff 2-Markov Menger P-space has only countably many non-isolated points
kind: general
concerns: {properties: [p-space, 2-markov-menger, t2, scattered]}
status: lean
lean: TopologyByExample.PSpace.countable_nonisolated
---
## Statement

In a [Hausdorff](../properties/t2.md) [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md), at most countably many points
are non-isolated.

## Proof

Cover the space by [clopen neighbourhoods](2-markov-menger-p-space-clopen-neighbourhood.md)
each containing at most one non-isolated point. The space is [Lindelöf](menger-implies-lindelof.md), so countably many of them suffice. $\blacksquare$
