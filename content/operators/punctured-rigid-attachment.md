---
name: Punctured rigid attachment
arity: 1
lean: TopologyByExample.PuncturedRigidAttachmentOp {arg1}
notation: '\mathcal{N}({arg1})'
phrase: the punctured rigid attachment of {arg1}
---
## Definition

Let $\mathcal R(K)$ be the [rigid attachment](rigid-attachment.md) of a space $K$. Each attached
branch $T_n$ is a union of countably many edges: arcs, each starting at a point of an earlier edge
(or, for the first edge, at the attachment point) and ending at a free end that lies on no other
edge. The **punctured rigid attachment** $\mathcal N(K)$ is the subspace of $\mathcal R(K)$
obtained by removing the free end of every edge of every attached branch.

## Notes

The free ends removed are endpoints of the attached branches, so the arcs joining each point of
$\mathcal N(K)$ to the copy $K \times \{0\}$ of $K$ stay inside $\mathcal N(K)$, and the projection
onto $K$ is still a retraction onto a closed copy of $K$. When $K$ is connected, separable and
metrizable with at least two points, the free ends are dense in $\mathcal R(K)$, so
$\mathcal N(K)$ is nowhere locally compact; if $K$ moreover has no
[cut point](../properties/has-cut-point.md), $\mathcal N(K)$ is [rigid](../properties/rigid.md),
like $\mathcal R(K)$.
