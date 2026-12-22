---
name: "Continuum indiscrete product is locally injectively path connected iff the space is locally path connected"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~arg1.locally-path-connected, result.locally-injectively-path-connected]
  - [~result.locally-injectively-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.locallyArc_iff_locallyPath_clause
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md) if and only if $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Every open neighbourhood of $(x,i)$ contains a cylinder $V \times I$ over an open path-connected neighbourhood $V$ of $x$, which is injectively path connected by the previous transfer. $\blacksquare$
