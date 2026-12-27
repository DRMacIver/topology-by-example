---
name: 'The nodec condition and one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.nodec, arg1.nodec]
  - [~arg1.nodec, ~arg1.compact, result.nodec]
  - [~arg1.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.NodecSpace.of_onePoint
lean_proof: >-
  ⟨TopologyByExample.NodecSpace.of_onePoint,
  TopologyByExample.NodecSpace.onePoint_compact,
  TopologyByExample.NodecSpace.onePoint_partition⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [nodec](../properties/nodec.md), then so is $X$. The converse
holds when $X$ is [compact](../properties/compact.md).
Also, $X^*$ is nodec whenever $X$ has a
[partition topology](../properties/partition-topology.md).

## Proof

Apply the [criterion on nowhere dense sets](one-point-compactification-nodec-criterion.md).
In a compact nodec space each nowhere dense set is closed and discrete,
therefore finite. In a partition topology the only nowhere dense set is
empty. $\blacksquare$
