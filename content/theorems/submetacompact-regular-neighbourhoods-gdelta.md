---
name: 'Regular neighbourhoods and closed sets in hereditarily Lindelöf spaces'
kind: general
concerns:
  properties: [submetacompact, hereditarily-lindelof, regular, gdelta-space]
status: lean
lean: TopologyByExample.HalfLineBridges.local_regular
---
## Statement

Suppose $X$ is [submetacompact](../properties/submetacompact.md)
and [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
If every point has a [regular](../properties/regular.md)
neighbourhood, then $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

The regular neighbourhoods are hereditarily Lindelöf as subspaces of $X$.
They are therefore [perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md)
and hence [$G_\delta$ spaces](perfectly-normal-implies-gdelta-space.md).
Now apply the [local criterion](submetacompact-local-gdelta-spaces.md).
$\blacksquare$
