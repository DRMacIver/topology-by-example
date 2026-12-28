---
name: 'Separable subspaces have countable bases'
order: 3
status: lean
lean: TopologyByExample.RankedSupports.Mixed.second
---
## Statement

Every separable subspace of $Y_k$ is second countable.

## Proof

Regard each point as a binary function on the pairs $(j,d)$ of
a factor and an admitted label for that factor. Every point
has countable support. The union of the supports of a countable
dense set in the subspace is countable. Outside that union, the
coordinates vanish on the entire subspace by continuity.
Restriction therefore embeds it into a countable binary cube.
$\blacksquare$
