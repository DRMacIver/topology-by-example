---
name: 'The nodec condition on the double-power-continuum indiscrete product'
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.nodec, arg1.partition-topology]
  - [~arg1.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.NodecSpace.prod_indiscrete_iff
lean_proof: >-
  ⟨TopologyByExample.NodecSpace.prod_indiscrete_iff.mp,
  TopologyByExample.NodecSpace.prod_indiscrete_iff.mpr⟩
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md)
$X\times I_{2^{2^{\mathfrak c}}}$ is [nodec](../properties/nodec.md) if and only if $X$
has a [partition topology](../properties/partition-topology.md).

## Proof

The indiscrete factor is not discrete, so the
[restriction on nodec products](product-nodec-discrete-or-partition.md)
forces $X$ to have a partition topology. Conversely, a
[product of partition topologies](product-partition-topology.md) is a
partition topology and is therefore [nodec](partition-topology-implies-nodec.md). $\blacksquare$
