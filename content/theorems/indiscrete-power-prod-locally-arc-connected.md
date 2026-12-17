---
name: "Power-continuum indiscrete product is locally arc connected iff the space is locally path connected"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [~arg1.locally-path-connected, result.locally-arc-connected]
  - [~result.locally-arc-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.IndiscretePowerProd.locallyArc_iff_locallyPath_clause
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ is [locally arc connected](../properties/locally-arc-connected.md) if and only if $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Every open neighbourhood of $(x,i)$ contains a cylinder $V \times I$ over an open path-connected neighbourhood $V$ of $x$, which is arc connected by the previous transfer. $\blacksquare$
