---
name: 'Finite-to-one local homeomorphisms lift second countability to Gδ spaces'
kind: general
concerns:
  properties: [gdelta-space, second-countable, locally-second-countable]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.second_countable
---
## Statement

Suppose $f:X\to Y$ is a finite-to-one local homeomorphism,
$X$ is a [$G_\delta$ space](../properties/gdelta-space.md)
and $Y$ is [second countable](../properties/second-countable.md).
Then $X$ is second countable.

## Proof

The codomain is hereditarily Lindelöf, so the
[open map theorem for finite fibres](finite-to-one-open-hereditarily-lindelof.md)
makes $X$ hereditarily Lindelöf as well. Each point of $X$
has an open neighbourhood homeomorphic to an open subset of $Y$.
Take a countable subcover by these neighbourhoods. The union
of their countable bases is a base for $X$, as in the
[local-to-global theorem](locally-second-countable-lindelof-implies-second-countable.md).
$\blacksquare$
