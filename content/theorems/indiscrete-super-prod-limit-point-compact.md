---
name: "Double-power-continuum indiscrete product is always limit point compact"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [result.limit-point-compact]
status: lean
lean: TopologyByExample.IndiscreteProd.limitPointCompact
---
## Statement

For every topological space $X$, $X \times I_{2^{2^{\mathfrak{c}}}}$ is [limit point compact](../properties/limit-point-compact.md).

## Proof

Every point $(x, i)$ in an infinite subset has a distinct topologically indistinguishable companion $(x, i')$ in its fibre, which is therefore a limit point of the subset. $\blacksquare$
