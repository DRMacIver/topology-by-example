---
name: 'Strong paracompactness of an open partition'
kind: general
concerns:
  properties: [strongly-paracompact]
status: lean
lean: TopologyByExample.StronglyParacompactSpace.of_open_partition
---
## Statement

If the members of a partition of $X$ are open and
[strongly paracompact](../properties/strongly-paracompact.md),
then $X$ is strongly paracompact.

## Proof

Restrict a given open cover to each piece and choose a star-finite
open refinement there. The resulting sets are open in $X$.
The combined refinement is star-finite since sets in different
pieces do not meet. $\blacksquare$
