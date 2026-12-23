---
name: "The continuum indiscrete product preserves real vector space topologies"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~arg1.real-tvs-topology, result.real-tvs-topology]
status: lean
lean: TopologyByExample.IndiscreteProducts.continuum_realVectorTopology
---
## Statement

If $X$ has [a real TVS topology](../properties/real-tvs-topology.md), then so does its [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$.

## Proof

A set of cardinality $\mathfrak{c}$ carries a real vector space structure, and with the indiscrete topology this is a topological vector space. Its product with $X$ is one too. $\blacksquare$
