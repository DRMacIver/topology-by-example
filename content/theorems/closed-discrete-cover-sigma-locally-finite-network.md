---
name: A countable closed discrete cover gives a σ-locally finite network
kind: general
status: lean
lean: TopologyByExample.sigmaLocallyFiniteNetwork_of_closed_discrete
concerns:
  properties: [sigma-locally-finite-network]
---
## Statement

If $X$ is the union of a sequence $(D_n)$ of closed discrete subspaces,
then it has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

All singletons form a network. For each $n$ the family of singletons
of points of $D_n$ is locally finite. Indeed, $D_n\setminus\{x\}$ is
closed for every $x\in X$, so its complement is a neighbourhood of $x$
meeting at most one singleton of this family. The families together
include every singleton. $\blacksquare$
