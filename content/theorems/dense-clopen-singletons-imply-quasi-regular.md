---
name: Dense clopen singletons suffice for quasi-regularity
kind: general
concerns:
  properties: [quasi-regular]
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_dense_clopen
---
## Statement

If the points $x$ for which $\{x\}$ is clopen form a dense set,
then $X$ is [quasi-regular](../properties/quasi-regular.md).

## Proof

Each nonempty open set contains a clopen singleton, which is its own closure. $\blacksquare$
