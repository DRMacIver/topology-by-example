---
name: 'Submaximality of the one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.submaximal, arg1.submaximal]
  - [~arg1.submaximal, ~result.nodec, result.submaximal]
status: lean
lean: TopologyByExample.SubmaximalSpace.onePoint_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.SubmaximalSpace.onePoint_iff.mp h).1,
  fun h k ↦ TopologyByExample.SubmaximalSpace.onePoint_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [submaximal](../properties/submaximal.md) if and only if $X$
is submaximal and $X^*$ is [nodec](../properties/nodec.md).

## Proof

Submaximality is [hereditary](subspace-submaximal.md) and
[implies the nodec condition](submaximal-implies-nodec.md).
Conversely, let $A$ have empty interior in $X^*$. Then $A\cap X$ has
empty interior in the open copy of $X$, so it is closed there by
submaximality, hence nowhere dense there. By the
[nodec criterion](one-point-compactification-nodec-criterion.md)
it is finite and closed in $X$, hence closed in $X^*$. Adjoining the
point at infinity if necessary shows that $A$ is closed. $\blacksquare$
