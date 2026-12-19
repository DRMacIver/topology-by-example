---
name: Closed subspaces of sequential spaces are sequential
kind: general
concerns:
  properties: [sequential]
status: lean
lean: TopologyByExample.PointExtension.sequential_closed
---
## Statement

Every closed subspace of a [sequential](../properties/sequential.md)
space is sequential.

## Proof

Suppose $F$ is closed in a sequential space $X$ and $A\subseteq F$
is sequentially closed in $F$. A sequence in $A$ converging in $X$
has its limit in $F$ by closedness, and converges to that point in
the subspace topology. Its limit therefore belongs to $A$. Thus
$A$ is sequentially closed in $X$, hence closed in $X$ and in $F$.
$\blacksquare$
