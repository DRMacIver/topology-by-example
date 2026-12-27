---
name: 'A dense resolvable subspace suffices'
kind: general
concerns:
  properties: [resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.map
---
## Statement

If $f:X\to Y$ is continuous and injective with dense range and $X$ is
[resolvable](../properties/resolvable.md), then $Y$ is resolvable.

## Proof

Take disjoint dense sets $A,B\subseteq X$. Injectivity keeps their
images disjoint. The preimage of each nonempty open set in $Y$ is
nonempty and open, so it meets both $A$ and $B$. Thus both images
are dense. $\blacksquare$
