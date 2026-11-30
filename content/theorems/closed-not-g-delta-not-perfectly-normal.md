---
name: A space with a closed set that is not a $G_\delta$ set is not perfectly normal
kind: general
status: lean
lean: TopologyByExample.not_perfectlyNormalSpace_of_isClosed
concerns:
  properties: [perfectly-normal]
---
## Statement

If a space $X$ has a closed subset that is not the intersection of countably
many open sets, then $X$ is not [perfectly normal](../properties/perfectly-normal.md).

## Proof

In a perfectly normal space every closed set is such an intersection.
$\blacksquare$
