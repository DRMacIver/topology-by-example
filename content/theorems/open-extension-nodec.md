---
name: 'An open extension is nodec iff the original topology is a partition topology'
kind: transfer
operator: open-extension
clauses:
  - [~result.nodec, arg1.partition-topology]
  - [~arg1.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.OpenExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.OpenExtension.nodec_iff.mp,
  TopologyByExample.OpenExtension.nodec_iff.mpr⟩
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is
[nodec](../properties/nodec.md) if and only if $X$ has a
[partition topology](../properties/partition-topology.md).

## Proof

If the topology of $X$ is not a partition topology, there is a nowhere
dense singleton, as in the [product criterion](product-nodec-discrete-or-partition.md).
It remains nowhere dense in the extension but is not closed there,
because the new point belongs to its closure.

Conversely any nowhere dense set in the extension meets the open copy
of $X$ in a nowhere dense set. In a partition topology the only such set
is empty. Thus the given set is empty or the new singleton, both closed. $\blacksquare$
