---
name: Rigidity of the extension by an asymmetric suspension
kind: transfer
operator: circle-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.rigid, result.rigid]
status: lean
lean: TopologyByExample.CircleExtension.rigid
lean_proof: fun h ↦ by let := h; exact TopologyByExample.CircleExtension.rigid
---
## Statement

The [extension by an asymmetric suspension](../operators/circle-extension.md)
of a nonempty [rigid](../properties/rigid.md) space $X$ is rigid.

## Proof

In the open extension $X^{\triangledown}$ the excluded point is the
unique point whose only neighbourhood is the whole space. Every
homeomorphism fixes this point and restricts to a homeomorphism
of $X$, so it is the identity. Since $X^{\triangledown}$ is connected
and has at least two points, its component in the disjoint sum with a
point cannot be interchanged with the singleton. Thus the sum is rigid.
The [asymmetric suspension preserves rigidity](asymmetric-suspension-rigid.md).
$\blacksquare$
