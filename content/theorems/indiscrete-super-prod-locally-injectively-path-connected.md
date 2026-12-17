---
name: "Double-power-continuum indiscrete product is locally injectively path connected iff the space is locally path connected"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.locally-path-connected, result.locally-injectively-path-connected]
  - [~result.locally-injectively-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.IndiscreteSuperProd.locallyArc_iff_locallyPath_clause
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X \times I_{2^{2^{\mathfrak{c}}}}$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md) if and only if $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Every open neighbourhood of $(x,i)$ contains a cylinder $V \times I$ over an open path-connected neighbourhood $V$ of $x$, which is injectively path connected by the previous transfer. $\blacksquare$
