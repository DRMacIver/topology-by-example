---
name: 'The nodec condition on the indiscrete double'
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.nodec, arg1.partition-topology]
  - [~arg1.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.NodecSpace.indiscreteDouble_iff
lean_proof: >-
  ⟨TopologyByExample.NodecSpace.indiscreteDouble_iff.mp,
  TopologyByExample.NodecSpace.indiscreteDouble_iff.mpr⟩
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md)
$X\times I_2$ is [nodec](../properties/nodec.md) if and only if $X$
has a [partition topology](../properties/partition-topology.md).

## Proof

The indiscrete factor is not discrete, so the
[restriction on nodec products](product-nodec-discrete-or-partition.md)
forces $X$ to have a partition topology. Conversely, a
[product of partition topologies](product-partition-topology.md) is a
partition topology and is therefore [nodec](partition-topology-implies-nodec.md). $\blacksquare$
