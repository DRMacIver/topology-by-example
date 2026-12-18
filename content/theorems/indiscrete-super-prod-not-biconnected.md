---
name: "Double-power-continuum indiscrete product of a nonempty space is not biconnected"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [arg1.empty-space-property, ~result.biconnected]
status: lean
lean: TopologyByExample.IndiscreteProd.not_biconnectedSpace_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{2^{\mathfrak{c}}}}$ is not [biconnected](../properties/biconnected.md).

## Proof

If $X \times I_{2^{2^{\mathfrak{c}}}}$ is connected, partitioning the infinite indiscrete fibre separates $X \times I_{2^{2^{\mathfrak{c}}}}$ into two disjoint non-singleton connected subsets. $\blacksquare$
