---
name: "Countable indiscrete product of a nonempty space is not biconnected"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [arg1.empty-space-property, ~result.biconnected]
status: lean
lean: TopologyByExample.IndiscreteProd.not_biconnectedSpace_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{\aleph_0}$ is not [biconnected](../properties/biconnected.md).

## Proof

If $X \times I_{\aleph_0}$ is connected, partitioning the infinite indiscrete fibre separates $X \times I_{\aleph_0}$ into two disjoint non-singleton connected subsets. $\blacksquare$
