---
name: Fixed points in a connector extension
kind: transfer
operator: connector-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, result.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ConnectorExtension.fixed
lean_proof: "fun _ ↦ TopologyByExample.ConnectorExtension.fixed"
---
## Statement

For a [$T_1$ space](../properties/t1.md) with at least two points,
its [connector extension](../operators/connector-extension.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Every self-homeomorphism is the
[lift of a homeomorphism of the base](connector-extension-torsion.md).
All such lifts fix $g$ and $w$. $\blacksquare$
