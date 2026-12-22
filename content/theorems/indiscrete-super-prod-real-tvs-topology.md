---
name: "The double-power-continuum indiscrete product preserves real vector space topologies"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.real-tvs-topology, result.real-tvs-topology]
status: lean
lean: TopologyByExample.IndiscreteProducts.super_realVectorTopology
---
## Statement

If $X$ has [a real TVS topology](../properties/real-tvs-topology.md), then so does its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak{c}}}}$.

## Proof

A set of cardinality $2^{2^{\mathfrak{c}}}$ carries a real vector space structure, and with the indiscrete topology this is a topological vector space. Its product with $X$ is one too. $\blacksquare$
