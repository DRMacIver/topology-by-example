---
name: Private sequence extensions of Hausdorff spaces
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.t2, result.t2]
status: lean
lean: TopologyByExample.FiniteLeafExtension.clopen_leaf
lean_proof: 'fun h ↦ by let := h; exact inferInstance'
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
of a [Hausdorff](../properties/t2.md) space is Hausdorff.

## Proof

For distinct original points, take inverse images under the projection
of disjoint open neighbourhoods in the original space. If either point
is an added point, its clopen singleton and the complement separate
the pair. $\blacksquare$
