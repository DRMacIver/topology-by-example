---
name: 'Every component of an ultraparacompact space has a least point'
kind: general
concerns:
  properties: [ultraparacompact, has-focal-point]
status: lean
lean: TopologyByExample.UltraparacompactSpace.least
---
## Statement

For each component $C$ of an [ultraparacompact](../properties/ultraparacompact.md) space
there is a point $p$ of $C$ belonging to the closure of every singleton
from $C$. Equivalently, every neighbourhood of $p$ contains $C$.

## Proof

If the closures of the singletons from $C$ have empty intersection,
their complements cover the space. Refine this cover by a disjoint open
cover. Its members are clopen, so a member meeting $C$ contains all of
$C$. This is impossible since each member of the original cover misses
at least one point of $C$.

Any point in the intersection belongs to $C$ because $C$ is closed. $\blacksquare$
